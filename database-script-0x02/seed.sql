---------------------------------
-- USERS (HOSTS + GUESTS)
---------------------------------
INSERT INTO users (user_id, first_name, last_name, email, password_hash, phone_number, role)
VALUES
('11111111-1111-1111-1111-111111111111', 'James', 'Mwangi', 'jmwangi@example.com', 'hash1', '0722123456', 'host'),
('22222222-2222-2222-2222-222222222222', 'Sarah', 'Otieno', 'sotieno@example.com', 'hash2', '0712345678', 'host'),
('33333333-3333-3333-3333-333333333333', 'Brian', 'Kamau', 'bkamau@example.com', 'hash3', NULL, 'guest'),
('44444444-4444-4444-4444-444444444444', 'Amina', 'Yusuf', 'amusuf@example.com', 'hash4', '0799988877', 'guest'),
('55555555-5555-5555-5555-555555555555', 'Admin', 'Main', 'admin@example.com', 'adminhash', NULL, 'admin');

---------------------------------
-- PROPERTIES
---------------------------------
INSERT INTO property (property_id, host_id, name, description, location, pricepernight)
VALUES
('aaaaaaa1-aaaa-aaaa-aaaa-aaaaaaaaaaa1', '11111111-1111-1111-1111-111111111111',
 'Nairobi Apartment', 'Modern 2-bedroom apartment near CBD.', 'Nairobi, Kenya', 4500.00),

('aaaaaaa2-aaaa-aaaa-aaaa-aaaaaaaaaaa2', '22222222-2222-2222-2222-222222222222',
 'Mombasa Beach House', 'Beachfront house with ocean view.', 'Mombasa, Kenya', 7500.00),

('aaaaaaa3-aaaa-aaaa-aaaa-aaaaaaaaaaa3', '11111111-1111-1111-1111-111111111111',
 'Naivasha Lake Cabin', 'Rustic cabin overlooking Lake Naivasha.', 'Naivasha, Kenya', 6500.00);

---------------------------------
-- BOOKINGS
---------------------------------
INSERT INTO booking (booking_id, property_id, user_id, start_date, end_date, total_price, status)
VALUES
('bbbbbbb1-bbbb-bbbb-bbbb-bbbbbbbbbbb1',
 'aaaaaaa1-aaaa-aaaa-aaaa-aaaaaaaaaaa1', '33333333-3333-3333-3333-333333333333',
 '2025-12-01', '2025-12-05', 18000.00, 'confirmed'),

('bbbbbbb2-bbbb-bbbb-bbbb-bbbbbbbbbbb2',
 'aaaaaaa2-aaaa-aaaa-aaaa-aaaaaaaaaaa2', '44444444-4444-4444-4444-444444444444',
 '2025-11-10', '2025-11-12', 15000.00, 'pending'),

('bbbbbbb3-bbbb-bbbb-bbbb-bbbbbbbbbbb3',
 'aaaaaaa3-aaaa-aaaa-aaaa-aaaaaaaaaaa3', '33333333-3333-3333-3333-333333333333',
 '2025-12-20', '2025-12-23', 19500.00, 'confirmed');

---------------------------------
-- PAYMENTS
---------------------------------
INSERT INTO payment (payment_id, booking_id, amount, payment_method)
VALUES
('ccccccc1-cccc-cccc-cccc-ccccccccccc1', 'bbbbbbb1-bbbb-bbbb-bbbb-bbbbbbbbbbb1', 18000.00, 'credit_card'),

('ccccccc2-cccc-cccc-cccc-ccccccccccc2', 'bbbbbbb3-bbbb-bbbb-bbbb-bbbbbbbbbbb3', 19500.00, 'paypal');

---------------------------------
-- REVIEWS
---------------------------------
INSERT INTO review (review_id, property_id, user_id, rating, comment)
VALUES
('ddddddd1-dddd-dddd-dddd-ddddddddddd1',
 'aaaaaaa1-aaaa-aaaa-aaaa-aaaaaaaaaaa1', '33333333-3333-3333-3333-333333333333',
 4, 'Very clean place and close to town!'),

('ddddddd2-dddd-dddd-dddd-ddddddddddd2',
 'aaaaaaa3-aaaa-aaaa-aaaa-aaaaaaaaaaa3', '33333333-3333-3333-3333-333333333333',
 5, 'Amazing lake views and cozy cabin. Would stay again!');

---------------------------------
-- MESSAGES
---------------------------------
INSERT INTO message (message_id, sender_id, recipient_id, message_body)
VALUES
('eeeeeee1-eeee-eeee-eeee-eeeeeeeeeee1',
 '33333333-3333-3333-3333-333333333333', '11111111-1111-1111-1111-111111111111',
 'Hi, is the Nairobi Apartment available during Christmas?'),

('eeeeeee2-eeee-eeee-eeee-eeeeeeeeeee2',
 '11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333333',
 'Yes, dates around 20th December are free.');
