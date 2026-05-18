CREATE TABLE member (
    mem_id NUMERIC(8) NOT NULL,
    mem_fname VARCHAR2(30),
    mem_lname VARCHAR2(30),
    mem_phone CHAR(10) NOT NULL,
    mem_joined_date DATE NOT NULL,
    mem_last_attend_date DATE
);

comment on COLUMN member.mem_id IS 'member ID (Unique)';
comment on COLUMN member.mem_fname IS 'member first name';
comment on COLUMN member.mem_lname IS 'member last name';
comment on COLUMN member.mem_phone IS 'member phone number';
comment on COLUMN member.mem_joined_date IS 'member joined date';
comment on COLUMN member.mem_last_attend_date IS 'member last attended date';

ALTER table member ADD CONSTRAINT member_pk PRIMARY KEY(mem_id);

INSERT into member (MEM_ID, MEM_FNAME, MEM_LNAME, MEM_PHONE, MEM_JOINED_DATE, MEM_LAST_ATTEND_DATE) VALUES
(100, "Mike", "Jackson", "0434394308", TO_DATE('22-04-2026', 'dd-mm-yyyy'), TO_DATE('22-04-2026', 'dd-mm-yyyy'));