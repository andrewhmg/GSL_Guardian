-- seed.sql for GSL Guardian (Updated to match new ERD)

-- Historical Content
INSERT INTO historical_content (year, title, description) VALUES
(1986, 'Record High Elevation', 'The Great Salt Lake reached its historic high of 4,211.6 feet.'),
(2022, 'Record Low Elevation', 'The lake dropped to its lowest recorded level of 4,188.2 feet.');

-- Home Gallery Images
INSERT INTO home_gallery_images (image_url, caption, is_featured) VALUES
('https://images.unsplash.com/photo-1502209524164-aced93f5552a', 'Sunset over the Antelope Island causeway', true);

-- Petitions
INSERT INTO petitions (title, description, status) VALUES
('Secure 1M Acre-Feet for GSL', 'Demand the legislature allocate permanent water rights.', 'Active');

-- Lake Stats
INSERT INTO lake_stats (stat_name, current_value, unit) VALUES
('Water Level', 4192.5, 'ft'),
('Salinity', 15.2, '%');

-- Donations Partners
INSERT INTO donations_partners (organization_name, category) VALUES
('Grow the Flow', 'Advocacy'),
('Friends of Great Salt Lake', 'Conservation');

-- Customers
INSERT INTO customers (name, email, phone) VALUES
('Andrew Hogge', 'andrewhogge1@gmail.com', '801-634-3574'),
('Sarah Jenkins', 'sjenkins@gslguardian.org', '801-555-0123');

-- Shipping Addresses
INSERT INTO shipping_addresses (customer_id, street_address, city, state, zip_code, country) VALUES
(1, '123 Main St', 'Provo', 'UT', '84604', 'USA');

-- Merch Items
INSERT INTO merch_items (product_name, price, stock_quantity, minimum_donation_amount) VALUES
('"Save the Blue" Heavy Tee', 32.00, 50, 25.00),
('Guardian Nalgene (32oz)', 22.00, 100, 15.00);

-- Merch Claims
INSERT INTO merch_claims (customer_id, merch_item_id, partner_id, donation_amount, size_selected) VALUES
(1, 1, 1, 35.00, 'L');

-- Claim Shipping
INSERT INTO claim_shipping (claim_id, shipping_address_id) VALUES (1, 1);
