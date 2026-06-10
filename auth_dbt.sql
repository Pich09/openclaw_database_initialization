-- SQL schema for auth_db

-- Roles
CREATE TABLE IF NOT EXISTS roles (
  role_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE
);

-- Users
CREATE TABLE IF NOT EXISTS users (
  user_id SERIAL PRIMARY KEY,
  telegram_id BIGINT UNIQUE,
  telegram_username VARCHAR(80),
  phone_number VARCHAR(40),
  full_name VARCHAR(255),
  customer_id VARCHAR(64),
  role_id INTEGER REFERENCES roles(role_id),
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  approved_at TIMESTAMP WITH TIME ZONE,
  CONSTRAINT users_phone_unique UNIQUE (phone_number)
);

-- Role permissions
CREATE TABLE IF NOT EXISTS role_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(role_id) ON DELETE CASCADE,
  mcp_server VARCHAR(128) NOT NULL,
  tool_name VARCHAR(128) NOT NULL,
  allowed BOOLEAN NOT NULL DEFAULT true,
  UNIQUE(role_id, mcp_server, tool_name)
);

-- Registration requests
CREATE TABLE IF NOT EXISTS registration_requests (
  request_id SERIAL PRIMARY KEY,
  telegram_id BIGINT,
  telegram_username VARCHAR(80),
  phone_number VARCHAR(40) NOT NULL,
  pairing_code VARCHAR(64),
  requested_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  reviewed_at TIMESTAMP WITH TIME ZONE,
  notes TEXT
);

-- Audit log
CREATE TABLE IF NOT EXISTS audit_log (
  log_id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id),
  action VARCHAR(100) NOT NULL,
  target_id INTEGER,
  details JSONB,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Seed default roles
INSERT INTO roles (name) VALUES
  ('admin'),
  ('customer'),
  ('sales'),
  ('finance'),
  ('internal')
ON CONFLICT (name) DO NOTHING;


-- Seed default role_permissions (idempotent)
-- admin wildcard
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, '*', '*', true FROM roles r WHERE r.name='admin'
  AND NOT EXISTS (
    SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.mcp_server='*' AND rp.tool_name='*'
  );

-- internal wildcard
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, '*', '*', true FROM roles r WHERE r.name='internal'
  AND NOT EXISTS (
    SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.mcp_server='*' AND rp.tool_name='*'
  );

-- customer permissions
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_customer', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_customer');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_customer_summary', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_customer_summary');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_invoices', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_invoices');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_payments', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_payments');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_recharge', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_recharge');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_offer_charges', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_offer_charges');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_cdr', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_cdr');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'diagnose_customer', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='diagnose_customer');

INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'main_db', 'get_subscriber_by_account', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='main_db' AND rp.tool_name='get_subscriber_by_account');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'main_db', 'get_balance_by_account', true FROM roles r WHERE r.name='customer'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='main_db' AND rp.tool_name='get_balance_by_account');

-- sales permissions
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_customer', true FROM roles r WHERE r.name='sales'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_customer');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_customer_summary', true FROM roles r WHERE r.name='sales'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_customer_summary');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'main_db', 'get_subscriber_by_account', true FROM roles r WHERE r.name='sales'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='main_db' AND rp.tool_name='get_subscriber_by_account');

-- finance permissions
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_invoices', true FROM roles r WHERE r.name='finance'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_invoices');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_payments', true FROM roles r WHERE r.name='finance'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_payments');
INSERT INTO role_permissions (role_id, mcp_server, tool_name, allowed)
SELECT r.role_id, 'cust_billing', 'get_offer_charges', true FROM roles r WHERE r.name='finance'
  AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id=r.role_id AND rp.mcp_server='cust_billing' AND rp.tool_name='get_offer_charges');

COMMIT;
