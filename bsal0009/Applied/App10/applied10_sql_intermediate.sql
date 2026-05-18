/*
Database Teaching Team
applied10_sql_intermediate.sql


student id:
student name:
last modified date:


*/


--1
SELECT
   MAX(enrolmark) AS highestmark
FROM
   uni.ENROLMENT
WHERE
   upper(UNITCODE) = 'FIT9136'
   AND OFSEMESTER = 2
   AND to_char(ofyear, 'YYYY') = '2019';




--2
SELECT
   to_char(AVG(enrolmark), '999.99') as average_mark
FROM
   uni.enrolment
WHERE
   upper(unitcode) = 'FIT2094'
   AND to_char(ofyear, 'YYYY') = '2020'
   AND ofsemester = 2;




--3
SELECT
   to_char(OFYEAR, 'YYYY') AS year,
   ofsemester,
   avg(enrolmark) AS avg_mark


FROM
   uni.ENROLMENT
WHERE
   upper(unitcode) = 'FIT9136'
GROUP BY
   to_char(ofyear, 'YYYY'),
   OFSEMESTER
ORDER BY
   year,
   OFSEMESTER;




--4
-- a.
SELECT
   COUNT(stuid) AS student_count
FROM
   uni.enrolment
WHERE
   upper(unitcode) = 'FIT1045'
   AND to_char(ofyear, 'YYYY') = '2019';






-- b. Repeat students are only counted once across 2019
SELECT
   COUNT(DISTINCT stuid)
FROM
   uni.enrolment
WHERE
   upper(unitcode) = 'FIT1045'
   AND to_char(ofyear, 'YYYY') = '2019';


--5
SELECT
   COUNT(prerequnitcode) AS number_of_prerequisites


FROM
   uni.prereq
WHERE
   upper(unitcode) = 'FIT5145';




--6






--7






--8






--9






--10








--11






--12






--13

















