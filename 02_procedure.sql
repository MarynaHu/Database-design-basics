
CREATE OR REPLACE PROCEDURE add_vehicles(
    IN  p_vehicles       vehicle_input[],
    OUT p_inserted_count INT,
    OUT p_total_mileage  BIGINT,
    OUT p_max_mileage    INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    WITH inserted AS (
        INSERT INTO company_vehicles (make, model, license_plate, year, mileage)
        SELECT v.make, v.model, v.license_plate, v.year, v.mileage
        FROM unnest(p_vehicles) AS v
        RETURNING mileage
    )
    SELECT count(*), COALESCE(sum(mileage), 0), max(mileage)
    INTO p_inserted_count, p_total_mileage, p_max_mileage
    FROM inserted;
END;
$$;
