/*
Database Teaching Team
applied9_sql_basic.sql

student id: 34960686
student name: Bevan Saldanha
last modified date: 10/5/2026

*/

/* Part A - Retrieving data from a single table */

-- A1
SELECT
    unitcode,
    unitname
FROM
    uni.unit
ORDER BY
    unitcode;

-- A2
SELECT *
FROM
    uni.student
WHERE
    upper(stuaddress) LIKE '%CAULFIELD'
ORDER BY
    stuid;

-- A3
SELECT 
    STUID,
    STUFNAME AS FIRSTNAME,
    STULNAME AS LASTNAME,
    TO_CHAR(studob, 'DD-Mon-YYYY') AS date_of_birth,
    STUADDRESS,
    STUPHONE,
    STUEMAIL
FROM
    uni.student
WHERE 
    upper(stulname) LIKE 'M%'
ORDER BY
    stuid;

-- A4
SELECT 
    STUID,
    STUFNAME,
    STULNAME,
    STUADDRESS
FROM
    uni.student
WHERE 
    upper(stulname) LIKE 'S%' 
    AND lower(STUFNAME) LIKE '%i%'

ORDER BY
    stuid;

-- A5
SELECT *

FROM
    uni.UNIT

WHERE 
    UPPER(UNITCODE) LIKE 'FIT1%'
ORDER BY
    UNITCODE;

-- A6
SELECT
    unitcode,
    ofsemester
FROM 
    uni.OFFERING
WHERE 
    to_char(OFYEAR, 'YYYY') = '2021'
ORDER BY
    unitcode,
    ofsemester;

-- A7
SELECT 
    to_char(ofyear, 'YYYY'), 
    UNITCODE
FROM 
    uni.OFFERING
WHERE
    OFSEMESTER = 2 AND (to_char(ofyear, 'YYYY') = '2019'
    OR to_char(ofyear, 'YYYY') = '2020')
ORDER BY
    ofyear, 
    UNITCODE;

-- A8
SELECT
    stuid,
    unitcode,
    enrolmark
FROM
    uni.ENROLMENT
WHERE
    OFSEMESTER = 2 AND to_char(ofyear, 'YYYY') = '2021' AND enrolmark < 50
ORDER BY
    stuid,
    unitcode;

-- A9
SELECT
    stuid
FROM 
    uni.ENROLMENT
WHERE
    ENROLMARK IS NULL 
    AND ENROLGRADE IS NULL
    AND UPPER(UNITCODE) = 'FIT3176'
    AND OFSEMESTER = 1
    AND TO_CHAR(OFYEAR, 'YYYY') = '2020'
ORDER BY
    STUID;


/* Part B - Retrieving data from multiple tables */

-- B1
SELECT
    unitcode,
    ofsemester,
    stafffname,
    stafflname
FROM
    uni.offering o
    JOIN uni.staff s 
    ON o.staffid = s.staffid
WHERE
    to_char(
        ofyear, 'yyyy'
    ) = '2021'
ORDER BY
    ofsemester,
    unitcode;


-- B2
SELECT 
    u.unitcode,
    u.unitname,
    to_char(o.ofyear, 'YYYY'),
    o.ofsemester
FROM
    uni.OFFERING o 
    JOIN uni.unit u
    ON upper(o.unitcode) = upper(u.unitcode)

ORDER BY
    u.unitcode,
    o.ofyear,
    o.ofsemester;


-- B3
SELECT
    s.STUID,
    s.stufname || ' ' || s.stulname AS Studentname,
    u.unitname
FROM
    uni.UNIT u
    JOIN uni.ENROLMENT e 
    ON UPPER(u.UNITCODE) = upper(e.UNITCODE)
    JOIN uni.STUDENT s 
    ON upper(e.stuid) = upper(s.stuid)

WHERE
    e.ofsemester = 1 AND
    to_char(e.ofyear, 'YYYY') = '2021'

ORDER BY
    u.unitname,
    s.stuid;

-- B4
SELECT
    s.stuid,
    s.stufname || ' ' || s.stulname AS fullname
FROM
    uni.student s 
    JOIN uni.enrolment e
    ON upper(s.stuid) = upper(e.stuid)
WHERE
    e.enrolmark >= 80 AND e.enrolmark <= 100 
    AND e.unitcode = 'FIT9132'
    AND e.ofsemester = 2
    AND to_char(e.ofyear, 'YYYY') = '2019'

ORDER BY
    fullname,
    s.stuid;

-- B5
SELECT
    unitcode,
    ofsemester,
    sc.cltype AS classtype,
    sc.clday AS classday,
    to_char(sc.cltime, 'HH:MM AM') AS classtime,
    sc.clduration * 60 AS classduration

FROM
    uni.SCHEDCLASS sc
    JOIN uni.STAFF st
    ON upper(sc.staffid) = upper(st.staffid)

WHERE
    upper(st.stafffname) = upper('Windham') 
    AND upper(st.stafflname) = upper('Ellard')
    AND to_char(sc.ofyear, 'YYYY') = '2021'

ORDER BY
    unitcode,
    ofsemester;

-- B6
SELECT
    

-- B7


-- B8


-- B9


-- B10
SELECT
    s.stufname || ' ' || s.stulname AS fullname,
    e.unitcode

FROM
    uni.student s 
    JOIN uni.enrolment e
    ON upper(s.stuid) = upper(e.stuid)
WHERE
    e.enrolmark IS NULL 
    AND e.ofsemester = 1
    AND to_char(e.ofyear, 'YYYY') = '2021'

ORDER BY
    fullname;
