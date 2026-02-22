-- schema.sql for GSL Guardian (Updated to match ERD)

-- 1. Stand alone: Historical_Content
CREATE TABLE IF NOT EXISTS historical_content (
    content_id SERIAL PRIMARY KEY,
    year INTEGER,
    title TEXT NOT NULL,
    description TEXT,
    image_url TEXT,
    display_order INTEGER
);

-- 2. Stand alone: Home Gallery Images
CREATE TABLE IF NOT EXISTS home_gallery_images (
    image_id SERIAL PRIMARY KEY,
    image_url TEXT NOT NULL,
    caption TEXT,
    upload_date TIMESTAMPTZ DEFAULT NOW(),
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INTEGER
);

-- 3. Stand alone: Petitions
CREATE TABLE IF NOT EXISTS petitions (
    petition_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    petition_link TEXT,
    deadline_date DATE,
    status TEXT,
    thumbnail_url TEXT,
    display_order INTEGER
);

-- 4. Stand alone: Lake_Stats
CREATE TABLE IF NOT EXISTS lake_stats (
    stat_id SERIAL PRIMARY KEY,
    stat_name TEXT NOT NULL,
    current_value DECIMAL,
    unit TEXT,
    last_updated TIMESTAMPTZ DEFAULT NOW(),
    source TEXT,
    historical_avg DECIMAL
);

-- 5. Stand alone: Donations Partners
CREATE TABLE IF NOT EXISTS donations_partners (
    partner_id SERIAL PRIMARY KEY,
    organization_name TEXT NOT NULL,
    description TEXT,
    logo_url TEXT,
    donation_link TEXT,
    category TEXT,
    display_order INTEGER
);

-- 6. Customers (Relationship start)
CREATE TABLE IF NOT EXISTS customers (
    customer_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    phone TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. Shipping_Addresses
CREATE TABLE IF NOT EXISTS shipping_addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    street_address TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    zip_code TEXT NOT NULL,
    country TEXT NOT NULL
);

-- 8. Merch_Items
CREATE TABLE IF NOT EXISTS merch_items (
    item_id SERIAL PRIMARY KEY,
    product_name TEXT NOT NULL,
    description TEXT,
    image_url TEXT,
    category TEXT,
    sizes_available TEXT,
    stock_quantity INTEGER DEFAULT 0,
    price DECIMAL(10, 2) NOT NULL,
    minimum_donation_amount DECIMAL(10, 2)
);

-- 9. Merch_Claims
CREATE TABLE IF NOT EXISTS merch_claims (
    claim_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    merch_item_id INTEGER REFERENCES merch_items(item_id),
    partner_id INTEGER REFERENCES donations_partners(partner_id),
    donation_amount DECIMAL(10, 2) NOT NULL,
    claim_date TIMESTAMPTZ DEFAULT NOW(),
    fulfillment_status TEXT DEFAULT 'Pending',
    tracking_number TEXT,
    size_selected TEXT
);

-- 10. Claim_Shipping (Junction/Bridge)
CREATE TABLE IF NOT EXISTS claim_shipping (
    claim_id INTEGER REFERENCES merch_claims(claim_id),
    shipping_address_id INTEGER REFERENCES shipping_addresses(address_id),
    PRIMARY KEY (claim_id, shipping_address_id)
);
