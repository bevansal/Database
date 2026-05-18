/*
Database Teaching Team
AT10.sql

student id: 34960686
student name: Bevan Saldanha
last modified date: 18 May 2026

*/
SET ECHO ON
SPOOL AT10-run.txt

SELECT
    d.drone_id,
    dt.dt_model,
    TO_CHAR(d.drone_pur_date, 'FMDD Month YYYY') AS purchasedate,
    COUNT(ds.drone_id) AS timeserviced
FROM
    drone.drone d
    JOIN drone.drone_type dt
        ON d.dt_code = dt.dt_code
    JOIN drone.drone_service ds
        ON d.drone_id = ds.drone_id
WHERE
    dt.dt_model <> 'DJI Inspire 2'
GROUP BY
    d.drone_id,
    dt.dt_model,
    d.drone_pur_date
HAVING
    COUNT(ds.drone_id) >
    (
        SELECT
            AVG(service_count)
        FROM
            (
                SELECT
                    COUNT(*) AS service_count
                FROM
                    drone.drone_service
                GROUP BY
                    drone_id
            )
    )
ORDER BY
    dt.dt_model,
    d.drone_id;

SPOOL OFF
SET ECHO OFF