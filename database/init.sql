-- Restaurant Recommender database
-- Runs automatically the first time the MySQL container starts.

CREATE DATABASE IF NOT EXISTS restaurant_db;
USE restaurant_db;

-- (a) A list of words and their synonyms.
-- Food words are linked to a cuisine, and some words to each other.
CREATE TABLE IF NOT EXISTS word_synonyms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  word VARCHAR(50) NOT NULL,
  synonym VARCHAR(50) NOT NULL
);

INSERT INTO word_synonyms (word, synonym) VALUES
  ('pizza', 'italian'),
  ('pasta', 'italian'),
  ('lasagna', 'italian'),
  ('shawarma', 'arabic'),
  ('falafel', 'arabic'),
  ('hummus', 'arabic'),
  ('musakhan', 'arabic'),
  ('maqluba', 'arabic'),
  ('burger', 'american'),
  ('fries', 'american'),
  ('hotdog', 'american'),
  ('sushi', 'japanese'),
  ('ramen', 'japanese'),
  ('curry', 'indian'),
  ('spicy', 'indian'),
  ('biryani', 'indian'),
  ('kebab', 'turkish'),
  ('doner', 'turkish'),
  ('lahmacun', 'turkish'),
  ('knafeh', 'dessert'),
  ('baklava', 'dessert'),
  ('cake', 'dessert'),
  ('sweets', 'dessert'),
  ('coffee', 'cafe'),
  ('breakfast', 'cafe'),
  ('latte', 'cafe'),
  ('doner', 'shawarma'),
  ('sweets', 'knafeh');

-- Restaurants to recommend (fictional examples).
CREATE TABLE IF NOT EXISTS restaurants (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  cuisine VARCHAR(50) NOT NULL,
  city VARCHAR(50) NOT NULL,
  price_range VARCHAR(10) NOT NULL,
  rating DECIMAL(2,1) NOT NULL,
  description VARCHAR(255)
);

INSERT INTO restaurants (name, cuisine, city, price_range, rating, description) VALUES
  ('Roma Corner', 'italian', 'Nablus', '$$', 4.6, 'Wood-fired pizza and fresh pasta.'),
  ('Little Napoli', 'italian', 'Ramallah', '$$$', 4.4, 'Classic Italian dishes in a cozy setting.'),
  ('Al-Bayt Kitchen', 'arabic', 'Nablus', '$', 4.8, 'Home-style musakhan and maqluba.'),
  ('Falafel House', 'arabic', 'Nablus', '$', 4.5, 'Hot falafel, hummus and fresh bread.'),
  ('Shawarma Station', 'arabic', 'Jenin', '$', 4.3, 'Chicken and meat shawarma wraps.'),
  ('Burger Hub', 'american', 'Nablus', '$$', 4.2, 'Smash burgers and crispy fries.'),
  ('Grill Street', 'american', 'Ramallah', '$$', 4.0, 'Burgers, hot dogs and milkshakes.'),
  ('Tokyo Bites', 'japanese', 'Ramallah', '$$$', 4.5, 'Sushi rolls and ramen bowls.'),
  ('Sakura Sushi', 'japanese', 'Nablus', '$$$', 4.1, 'Fresh sushi and bento boxes.'),
  ('Spice Route', 'indian', 'Ramallah', '$$', 4.4, 'Curries, biryani and naan.'),
  ('Istanbul Grill', 'turkish', 'Nablus', '$$', 4.7, 'Kebab, doner and lahmacun.'),
  ('Bosphorus Kitchen', 'turkish', 'Hebron', '$$', 4.3, 'Traditional Turkish grill.'),
  ('Knafeh Palace', 'dessert', 'Nablus', '$', 4.9, 'Famous Nabulsi knafeh, served hot.'),
  ('Sweet Corner', 'dessert', 'Ramallah', '$', 4.2, 'Baklava, cakes and oriental sweets.'),
  ('Morning Brew', 'cafe', 'Nablus', '$', 4.4, 'Coffee, lattes and all-day breakfast.'),
  ('Book & Bean', 'cafe', 'Ramallah', '$$', 4.3, 'Quiet cafe with books and desserts.');

-- User the app connects with.
CREATE USER IF NOT EXISTS 'appuser'@'%' IDENTIFIED WITH mysql_native_password BY 'apppass';
GRANT SELECT ON restaurant_db.* TO 'appuser'@'%';
FLUSH PRIVILEGES;

-- Client feedback: add bakeries
INSERT INTO word_synonyms (word, synonym) VALUES
  ('manakish', 'bakery'),
  ('zaatar', 'bakery'),
  ('bread', 'bakery');

INSERT INTO restaurants (name, cuisine, city, price_range, rating, description) VALUES
  ('Zaatar Oven', 'bakery', 'Nablus', '$', 4.7, 'Fresh manakish with zaatar and cheese.'),
  ('Golden Bakery', 'bakery', 'Ramallah', '$', 4.3, 'Bread, pastries and morning manakish.');

-- Added by Serene: one more Turkish restaurant
INSERT INTO restaurants (name, cuisine, city, price_range, rating, description) VALUES
  ('Anatolia House', 'turkish', 'Ramallah', '$$', 4.5, 'Kebab platters and fresh pide.');
