from sqlalchemy import Column, Integer, String, Float, Numeric, ForeignKey
from sqlalchemy.orm import relationship
from src.database.connection import Base


class Airport(Base):
    __tablename__ = "airports"

    id = Column(Integer, primary_key=True, autoincrement=True)
    iata_code = Column(String, nullable=False)
    airport_name = Column(String, nullable=False)
    city = Column(String, nullable=False)
    region = Column(String)
    country = Column(String, nullable=False)
    continent = Column(String, nullable=False)
    latitude_deg = Column(Float, nullable=False)
    longitude_deg = Column(Float, nullable=False)
    pax_number_stat = Column(Integer)
    max_runway_length_m = Column(Integer)
    notes = Column(String)

    def __repr__(self):
        return f"<Airport(iata_code='{self.iata_code}', name='{self.airport_name}')>"


class Aircraft(Base):
    __tablename__ = "aircrafts"

    id = Column(Integer, primary_key=True, autoincrement=True)
    name = Column(String, nullable=False)
    icao_code = Column(String, nullable=False, unique=True)
    manufacturer = Column(String, nullable=False)
    max_seats = Column(Integer, nullable=False)
    cruise_speed_kmh = Column(Float, nullable=False)
    range_km = Column(Float, nullable=False)
    runway_req_m = Column(Integer, nullable=False)
    fuel_capacity_liters = Column(Integer, nullable=False)
    fuel_burn_per_hour_liters = Column(Float, nullable=False)
    acquisition_cost = Column(Numeric(12, 2), nullable=False)
    maintenance_cost_per_hour = Column(Numeric(10, 2), nullable=False)
    crew_cost_per_flight_hour = Column(Numeric(10, 2), nullable=False)

    # Relationships
    fleets = relationship("Fleet", back_populates="aircraft")

    def __repr__(self):
        return f"<Aircraft(name='{self.name}', icao='{self.icao_code}')>"


class Airline(Base):
    __tablename__ = "airlines"

    id = Column(Integer, primary_key=True, autoincrement=True)
    name = Column(String, nullable=False, unique=True)
    country = Column(String, nullable=False)
    cash_balance = Column(Numeric(15, 2), nullable=False)
    loan_balance = Column(Numeric(15, 2), default=0)
    created_year = Column(Integer, nullable=False)
    current_year = Column(Integer, nullable=False)
    current_week = Column(Integer, nullable=False)

    # Relationships
    fleets = relationship("Fleet", back_populates="airline")
    routes = relationship("Route", back_populates="airline")

    def __repr__(self):
        return f"<Airline(name='{self.name}', balance={self.cash_balance})>"


class Fleet(Base):
    __tablename__ = "fleets"

    id = Column(Integer, primary_key=True, autoincrement=True)
    airline_id = Column(Integer, ForeignKey("airlines.id"), nullable=False)
    aircraft_id = Column(Integer, ForeignKey("aircrafts.id"), nullable=False)
    registration = Column(String, nullable=False, unique=True)
    status = Column(String, default="active")

    # Relationships
    airline = relationship("Airline", back_populates="fleets")
    aircraft = relationship("Aircraft", back_populates="fleets")
    routes = relationship("Route", back_populates="fleet")

    def __repr__(self):
        return f"<Fleet(registration='{self.registration}', status='{self.status}')>"


class Route(Base):
    __tablename__ = "routes"

    id = Column(Integer, primary_key=True, autoincrement=True)
    airline_id = Column(Integer, ForeignKey("airlines.id"), nullable=False)
    origin_airport_id = Column(Integer, ForeignKey("airports.id"), nullable=False)
    destination_airport_id = Column(Integer, ForeignKey("airports.id"), nullable=False)
    fleet_id = Column(Integer, ForeignKey("fleets.id"), nullable=False)

    frequency_weekly = Column(Integer)
    ticket_price = Column(Numeric(10, 2))

    # Relationships
    airline = relationship("Airline", back_populates="routes")
    fleet = relationship("Fleet", back_populates="routes")

    # Foreign key relationships
    origin_airport = relationship("Airport", foreign_keys=[origin_airport_id])
    destination_airport = relationship("Airport", foreign_keys=[destination_airport_id])

    def __repr__(self):
        return f"<Route(id={self.id}, price={self.ticket_price})>"
