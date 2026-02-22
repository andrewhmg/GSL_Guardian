import dotenv from "dotenv";
import express from "express";
import cors from "cors";
import pkg from "pg";

dotenv.config();

const { Pool } = pkg;
const app = express();
const port = process.env.PORT || 4000;

app.use(cors());
app.use(express.json());

const pool = new Pool({
  host: process.env.DB_HOST || "localhost",
  port: Number(process.env.DB_PORT || 5432),
  user: process.env.DB_USER || "gsl_user",
  password: process.env.DB_PASSWORD || "gsl_password",
  database: process.env.DB_NAME || "gsl_guardian",
});

// GET petitions count (signatures)
app.get("/api/signatures/count", async (req, res) => {
  try {
    const result = await pool.query("SELECT COUNT(*) FROM customers");
    res.json({ count: parseInt(result.rows[0].count) });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Failed to fetch count" });
  }
});

// POST new signature
app.post("/api/signatures", async (req, res) => {
  const { full_name, email } = req.body;
  if (!full_name || !email) {
    return res.status(400).json({ error: "Name and email are required" });
  }

  try {
    await pool.query(
      "INSERT INTO customers (name, email) VALUES ($1, $2) ON CONFLICT (email) DO UPDATE SET name = $1",
      [full_name, email]
    );

    const countResult = await pool.query("SELECT COUNT(*) FROM customers");
    
    res.status(201).json({ 
        success: true, 
        newCount: parseInt(countResult.rows[0].count) 
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Failed to sign petition" });
  }
});

// POST new donation + shipping + claims
app.post("/api/donations", async (req, res) => {
  const { full_name, email, address, city, state, zip, items } = req.body;

  try {
    // 1. Map 'users' logic to 'customers' since ERD uses customers for relationships
    const custRes = await pool.query(
      "INSERT INTO customers (name, email) VALUES ($1, $2) ON CONFLICT (email) DO UPDATE SET name = $1 RETURNING customer_id",
      [full_name, email]
    );
    const customerId = custRes.rows[0].customer_id;

    // 2. Shipping Address (references customer_id)
    const shipRes = await pool.query(
      "INSERT INTO shipping_addresses (customer_id, street_address, city, state, zip_code, country) VALUES ($1, $2, $3, $4, $5, 'USA') RETURNING address_id",
      [customerId, address, city, state, zip]
    );
    const addressId = shipRes.rows[0].address_id;

    // 3. Process each item in cart
    for (const item of items) {
      const claimRes = await pool.query(
        "INSERT INTO merch_claims (customer_id, merch_item_id, donation_amount, size_selected) VALUES ($1, $2, $3, 'N/A') RETURNING claim_id",
        [customerId, item.id, item.price]
      );
      
      await pool.query(
        "INSERT INTO claim_shipping (claim_id, shipping_address_id) VALUES ($1, $2)",
        [claimRes.rows[0].claim_id, addressId]
      );
    }

    res.status(201).json({ success: true });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Checkout failed" });
  }
});

app.listen(port, () => {
  console.log(`GSL Backend listening on port ${port}`);
});
