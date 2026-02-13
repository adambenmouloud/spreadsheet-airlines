CREATE TABLE aircrafts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    icao_code TEXT NOT NULL UNIQUE,
    manufacturer TEXT NOT NULL,
    max_seats INT NOT NULL,
    
    cruise_speed_kmh FLOAT NOT NULL,              -- e.g., 834
    range_km FLOAT NOT NULL,                      -- e.g., 5556
    runway_req_m INT NOT NULL,                    -- e.g., 2743
    
    fuel_capacity_liters INT NOT NULL,
    fuel_burn_per_hour_liters FLOAT NOT NULL,    -- e.g., 2839
    
    acquisition_cost DECIMAL(12,2) NOT NULL,
    maintenance_cost_per_hour DECIMAL(10,2) NOT NULL,
    crew_cost_per_flight_hour DECIMAL(10,2) NOT NULL
);


INSERT INTO aircrafts (id, name, icao_code, manufacturer, max_seats, cruise_speed_kmh, range_km, runway_req_m, fuel_capacity_liters, fuel_burn_per_hour_liters, acquisition_cost, maintenance_cost_per_hour, crew_cost_per_flight_hour) VALUES
(1, 'Boeing 737-700', 'B737', 'Boeing', 149, 828, 6370, 2040, 26020, 2850, 89100000.00, 1650.00, 750.00),
(2, 'Boeing 737-800', 'B738', 'Boeing', 189, 838, 5765, 2316, 26020, 3180, 106100000.00, 1820.00, 800.00),
(3, 'Boeing 737-900ER', 'B739', 'Boeing', 220, 823, 5460, 3000, 29660, 3400, 112600000.00, 1950.00, 850.00),
(4, 'Airbus A319', 'A319', 'Airbus', 156, 829, 6950, 1850, 24210, 2900, 92300000.00, 1700.00, 750.00),
(5, 'Airbus A320', 'A320', 'Airbus', 180, 829, 6100, 2100, 24210, 3200, 101000000.00, 1900.00, 800.00),
(6, 'Airbus A321', 'A321', 'Airbus', 220, 829, 5950, 2560, 24050, 3600, 118300000.00, 2100.00, 900.00);