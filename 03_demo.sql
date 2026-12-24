DO $$
DECLARE
    v_count INT;
    v_total BIGINT;
    v_max   INT;
BEGIN
    CALL add_vehicles(
        ARRAY[
            ROW('Renault',    'Master',   'AA1001BB', 2020,  85000),
            ROW('Mercedes',   'Sprinter', 'AA1002BB', 2021,  64000),
            ROW('Volkswagen', 'Crafter',  'AA1003BB', 2018, 142000),
            ROW('Toyota',     'Hilux',    'AA1004BB', 2023,  21000)
        ]::vehicle_input[],
        v_count, v_total, v_max
    );

    RAISE NOTICE 'Вставлено рядків: %', v_count;
    RAISE NOTICE 'Сумарний пробіг: %', v_total;
    RAISE NOTICE 'Максимальний пробіг: %', v_max;
END;
$$;

-- Перевірка вмісту таблиці
SELECT id, full_name, license_plate, year, mileage, status
FROM company_vehicles
WHERE license_plate LIKE 'AA100_BB'
ORDER BY id;
