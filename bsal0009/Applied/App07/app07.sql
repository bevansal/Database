drop table agent cascade constraints purge;

CREATE TABLE agent (
    agent_code NUMERIC(3) CONSTRAINT agent_pk PRIMARY KEY,
    agent_areacode VARCHAR2(30),
    agent_lname VARCHAR2(50),
    agent_phone CHAR(8) NOT NULL,
    agent_ytd_sls NUMBER(8, 2) NOT NULL
);

COMMENT ON COLUMN agent.agent_code IS 'agent code (Unique)';
COMMENT ON COLUMN agent.agent_areacode IS 'agent area code';
COMMENT ON COLUMN agent.agent_lname IS 'agent last name';
COMMENT ON COLUMN agent.agent_phone IS 'agent phone number';
COMMENT ON COLUMN agent.agent_ytd_sls IS 'agent year to date sales';

