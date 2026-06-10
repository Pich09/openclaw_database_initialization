-- In Main DB
CREATE TABLE IF NOT EXISTS MCP_SUBSCRIBERS (
  account_no_masked    VARCHAR(30),
  subscriber_no_masked VARCHAR(30),
  external_no_masked   VARCHAR(30),
  offer_value          VARCHAR(240),
  last_trans_date      DATE,
  core_balance         NUMERIC(22,8),
  acct_expire_date     DATE,
  current_state        INTEGER,
  creation_date        DATE,
  date_enter_active    DATE,
  payment_mode1        INTEGER
);
