DROP TYPE IF EXISTS vehicle_input CASCADE;
CREATE TYPE vehicle_input AS (
    make          VARCHAR(50),
    model         VARCHAR(50),
    license_plate VARCHAR(20),
    year          INT,
    mileage       INT
);
