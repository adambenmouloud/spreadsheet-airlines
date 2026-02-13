CREATE TABLE airlines (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    country TEXT NOT NULL,
    cash_balance DECIMAL(15,2) NOT NULL,
    loan_balance DECIMAL(15,2) DEFAULT 0,
    created_year INT NOT NULL,
    current_year INT NOT NULL,
    current_week INT NOT NULL
);

CREATE TABLE fleets (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    airline_id INTEGER NOT NULL,
    aircraft_id INTEGER NOT NULL,  -- FK to aircraft table
    registration TEXT NOT NULL UNIQUE,
    status TEXT DEFAULT 'active',  -- active, maintenance, stored
    
    FOREIGN KEY (airline_id) REFERENCES airlines(id),
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(id)
);

CREATE TABLE routes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    airline_id INTEGER NOT NULL,
    origin_airport_id TEXT NOT NULL,
    destination_airport_id TEXT NOT NULL,
    fleet_id INTEGER NOT NULL,  -- FK to fleet
    
    frequency_weekly INT,  -- 1-7 flights per week
    ticket_price DECIMAL(10,2),
    
    FOREIGN KEY (airline_id) REFERENCES airlines(id),
    FOREIGN KEY (origin_airport_id) REFERENCES airports(id),
    FOREIGN KEY (destination_airport_id) REFERENCES airports(id),
    FOREIGN KEY (fleet_id) REFERENCES fleets(id)
);