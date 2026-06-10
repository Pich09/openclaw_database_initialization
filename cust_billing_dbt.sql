--customer billing system

CREATE TABLE IF NOT EXISTS MCP_CUSTOMER (
  account_no_masked    VARCHAR(30),
  bill_company         VARCHAR(168),
  bill_lname           VARCHAR(168),
  bill_fname           VARCHAR(84),
  account_status       INTEGER NOT NULL,
  date_created         DATE NOT NULL,
  collection_indicator INTEGER NOT NULL,
  account_type         INTEGER NOT NULL,
  rn                   INTEGER,
  cnt                  INTEGER
);

CREATE TABLE IF NOT EXISTS MCP_CUST_COLL (
  account_no_masked VARCHAR(30),
  enter_date        DATE NOT NULL,
  cured_date        DATE,
  due_amount        NUMERIC
);

CREATE TABLE IF NOT EXISTS MCP_INVOICES (
  account_no_masked VARCHAR(30),
  invoice_no        INTEGER NOT NULL,
  statement_date    DATE,
  closed_date       DATE,
  total_due         NUMERIC,
  balance_due       NUMERIC
);

CREATE TABLE IF NOT EXISTS MCP_PAYMENT (
  account_no_masked VARCHAR(30),
  tracking_id       INTEGER NOT NULL,
  trans_date        DATE NOT NULL,
  trans_amount      NUMERIC,
  orig_bill_ref_no  INTEGER,
  trans_submitter   VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS MCP_RCHG (
  subscr_no            BIGINT,
  account_no           BIGINT,
  account_no_masked    VARCHAR(30),
  subscriber_no_masked VARCHAR(30),
  recharge_date_time   TIMESTAMP,
  face_value           NUMERIC,
  recharge_user        VARCHAR(20),
  recharge_id          BIGINT,
  recharge_id2         BIGINT
);

CREATE TABLE IF NOT EXISTS MCP_OFFER_CHARGE (
  account_no_masked       VARCHAR(30),
  subscriber_no_masked    VARCHAR(30),
  offer_inst_id           BIGINT NOT NULL,
  active_dt               DATE NOT NULL,
  inactive_dt             DATE,
  rc_term_inst_id         BIGINT NOT NULL,
  amount                  NUMERIC,
  from_date               DATE NOT NULL,
  to_date                 DATE NOT NULL,
  create_date             DATE NOT NULL,
  billing_sequence_number INTEGER NOT NULL,
  split_row_num           INTEGER NOT NULL,
  offer_name              VARCHAR(240) NOT NULL
);

CREATE TABLE IF NOT EXISTS mcp_cdr_details (
    account_no_masked    VARCHAR(30),
    subscriber_no_masked VARCHAR(30),
    trans_dt             DATE NOT NULL,
    rate_dt              DATE NOT NULL,
    rated_units          NUMERIC(18) NOT NULL,
    charged_amount       NUMERIC,
    calltypeid           NUMERIC(10) NOT NULL,
    calltype             VARCHAR(240) NOT NULL
);
