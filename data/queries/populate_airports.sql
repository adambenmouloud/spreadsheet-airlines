-- Globally adaptable airports table (future-proof schema)
CREATE TABLE airports (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    iata_code TEXT NOT NULL,                -- 3-letter IATA code
    airport_name TEXT NOT NULL,
    city TEXT NOT NULL,
    region TEXT,                   -- State for US, province/region elsewhere, or NULL
    country TEXT NOT NULL,
    continent TEXT NOT NULL,
    latitude_deg REAL NOT NULL,                -- Decimal degrees (positive = North)
    longitude_deg REAL NOT NULL,               -- Decimal degrees (positive = East)
    pax_number_stat INTEGER,                   -- Total passengers 2024 (enplaned + deplaned + transit)
    max_runway_length_m INTEGER,               -- Longest paved runway in meters
    notes TEXT
);


-- Insert top 20 busiest in CA, NV, AZ, WA, OR, HI (2024 approx. totals)
INSERT INTO airports 
    (iata_code, airport_name, city, region, country, continent, 
     latitude_deg, longitude_deg, pax_number_stat, max_runway_length_m, notes)
VALUES
('LAX',  'Los Angeles International Airport', 'Los Angeles', 'CA', 'United States', 'North America', 33.9416, -118.4085, 76588028, 3938.9304, 'West Coast busiest; major international hub'),
('LAS', 'Harry Reid International Airport', 'Las Vegas', 'NV', 'United States', 'North America', 36.0800, -115.1522, 58482005, 4423.8672, 'Record year for leisure/gaming traffic'),
('PHX', 'Phoenix Sky Harbor International Airport', 'Phoenix', 'AZ', 'United States', 'North America', 33.4343, -112.0116, 52330000, 3501.8472, 'Large Southwest domestic hub'),
('SFO', 'San Francisco International Airport', 'San Francisco', 'CA', 'United States', 'North America', 37.6213, -122.3790, 54119000, 3617.976, 'Key transpacific & tech gateway'),
('SEA', 'Seattle-Tacoma International Airport', 'Seattle', 'WA', 'United States', 'North America', 47.4490, -122.3093, 46934000, 3627.4248, 'Strong Pacific Northwest growth'),
('SAN', 'San Diego International Airport', 'San Diego', 'CA', 'United States', 'North America', 32.7336, -117.1897, 27000000, 2865.4248, 'Busy coastal regional with scenic approach'),
('HNL', 'Daniel K. Inouye International Airport', 'Honolulu', 'HI', 'United States', 'North America', 21.3187, -157.9224, 25000000, 3722.5224, 'Hawaii''s main inter-island & tourist hub'),
('SMF', 'Sacramento International Airport', 'Sacramento', 'CA', 'United States', 'North America', 38.6954, -121.5908, 14000000, 2621.28, 'Growing Northern California hub'),
('SNA', 'John Wayne Airport', 'Orange County', 'CA', 'United States', 'North America', 33.6757, -117.8682, 12000000, 1747.776, 'Popular for SoCal leisure & business'),
('PDX', 'Portland International Airport', 'Portland', 'OR', 'United States', 'North America', 45.5887, -122.5975, 20000000, 3352.8, 'Major Pacific Northwest gateway'),
('SJC', 'Norman Y. Mineta San Jose International Airport', 'San Jose', 'CA', 'United States', 'North America', 37.3626, -121.9290, 15000000, 3352.8, 'Silicon Valley focus'),
('OAK', 'Oakland International Airport', 'Oakland', 'CA', 'United States', 'North America', 37.7213, -122.2210, 11000000, 3048, 'Bay Area low-cost & cargo alternative'),
('OGG', 'Kahului Airport', 'Kahului, Maui', 'HI', 'United States', 'North America', 20.8987, -156.4305, 7000000, 2133.6, 'Maui tourist & inter-island hub'),
('RNO', 'Reno-Tahoe International Airport', 'Reno', 'NV', 'United States', 'North America', 39.4991, -119.7681, 5000000, 2743.5048, 'Casino/leisure growth'),
('KOA', 'Ellison Onizuka Kona International Airport', 'Kailua-Kona', 'HI', 'United States', 'North America', 19.7388, -156.0456, 4000000, 3352.8, 'Big Island tourist gateway'),
('GEG', 'Spokane International Airport', 'Spokane', 'WA', 'United States', 'North America', 47.6199, -117.5338, 4000000, 3353.4096, 'Eastern Washington regional'),
('TUS', 'Tucson International Airport', 'Tucson', 'AZ', 'United States', 'North America', 32.1168, -110.9414, 3500000, 3352.8, 'Southern Arizona hub'),
('LIH', 'Lihue Airport', 'Lihue, Kauai', 'HI', 'United States', 'North America', 21.9750, -159.3390, 3000000, 2438.4, 'Kauai tourist airport'),
('ONT', 'Ontario International Airport', 'Ontario', 'CA', 'United States', 'North America', 34.0560, -117.6012, 7084864, 3779.52, 'Inland Empire growth airport'),
('BOI', 'Boise Airport', 'Boise', 'ID', 'United States', 'North America', 43.5658, -116.2226, 4500000, 2975.7624, 'Strong regional; adjacent state but often grouped in West');