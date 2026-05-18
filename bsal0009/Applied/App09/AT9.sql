/*
Database Teaching Team
AT9.sql

student id: 34960686
student name: Bevan Saldanha
last modified date: 10/5/2026

*/


SELECT
    r.rent_no AS RENTAL_NO,
    r.drone_id AS DRONE_ID,
    dt.dt_model AS DT_MODEL,
    m.manuf_name AS MANUF_NAME,
    TO_CHAR(r.rent_out_dt, 'DD Mon YYYY HH12:MI AM') AS DATE_TIME_OUT,
    eo.emp_no || ' ' || eo.emp_fname || ' ' || eo.emp_lname AS EMPLOYEE_OUT,
    ei.emp_no || ' ' || ei.emp_fname || ' ' || ei.emp_lname AS EMPLOYEE_IN
FROM
    drone.RENTAL r
    JOIN drone.DRONE d
    ON r.drone_id = d.drone_id

    JOIN drone.DRONE_TYPE dt
    ON d.dt_code = dt.dt_code

    JOIN drone.MANUFACTURER m
    ON dt.manuf_id = m.manuf_id

    JOIN drone.EMPLOYEE eo
    ON r.emp_no_out = eo.emp_no

    JOIN drone.EMPLOYEE ei
    ON r.emp_no_in = ei.emp_no

ORDER BY
    r.rent_out_dt DESC;
