CREATE TABLE IF NOT EXISTS users(
 id BIGSERIAL PRIMARY KEY, telegram_id BIGINT UNIQUE NOT NULL, username TEXT, first_name TEXT,
 language TEXT NOT NULL DEFAULT 'ar', vlt NUMERIC(24,8) NOT NULL DEFAULT 0 CHECK(vlt>=0),
 xp BIGINT NOT NULL DEFAULT 0 CHECK(xp>=0), level INT NOT NULL DEFAULT 1,
 wallet_address TEXT, wallet_verified BOOLEAN NOT NULL DEFAULT FALSE,
 advertiser_status TEXT NOT NULL DEFAULT 'none',
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS roles(user_id BIGINT REFERENCES users(id) ON DELETE CASCADE, role TEXT NOT NULL, PRIMARY KEY(user_id,role));
CREATE TABLE IF NOT EXISTS tasks(id BIGSERIAL PRIMARY KEY,title TEXT NOT NULL,description TEXT,kind TEXT NOT NULL CHECK(kind IN('platform','advertiser')),reward_xp INT NOT NULL DEFAULT 0,reward_vlt NUMERIC(24,8) NOT NULL DEFAULT 0,active BOOLEAN NOT NULL DEFAULT TRUE);
CREATE TABLE IF NOT EXISTS task_completions(id BIGSERIAL PRIMARY KEY,user_id BIGINT REFERENCES users(id),task_id BIGINT REFERENCES tasks(id),status TEXT NOT NULL DEFAULT 'pending',created_at TIMESTAMPTZ DEFAULT now(),UNIQUE(user_id,task_id));
CREATE TABLE IF NOT EXISTS advertisers(id BIGSERIAL PRIMARY KEY,user_id BIGINT UNIQUE REFERENCES users(id),company TEXT NOT NULL,contact TEXT NOT NULL,about TEXT,status TEXT NOT NULL DEFAULT 'pending',created_at TIMESTAMPTZ DEFAULT now());
CREATE TABLE IF NOT EXISTS campaigns(id BIGSERIAL PRIMARY KEY,advertiser_id BIGINT REFERENCES advertisers(id),title TEXT NOT NULL,description TEXT,budget NUMERIC(24,8) NOT NULL,slots INT NOT NULL,reward NUMERIC(24,8) NOT NULL,status TEXT NOT NULL DEFAULT 'pending_review',created_at TIMESTAMPTZ DEFAULT now(),approved_by BIGINT REFERENCES users(id),approved_at TIMESTAMPTZ);
CREATE TABLE IF NOT EXISTS wallet_settings(id INT PRIMARY KEY DEFAULT 1,ton_per_vlt NUMERIC(24,12) NOT NULL DEFAULT 0,withdraw_fee_ton NUMERIC(24,9) NOT NULL DEFAULT 0,min_withdraw_ton NUMERIC(24,9) NOT NULL DEFAULT 0.1,daily_vlt_cap NUMERIC(24,8) NOT NULL DEFAULT 2,conversion_enabled BOOLEAN NOT NULL DEFAULT FALSE,withdrawals_enabled BOOLEAN NOT NULL DEFAULT FALSE);
INSERT INTO wallet_settings(id) VALUES(1) ON CONFLICT DO NOTHING;
CREATE TABLE IF NOT EXISTS ledger(id BIGSERIAL PRIMARY KEY,user_id BIGINT REFERENCES users(id),kind TEXT NOT NULL,asset TEXT NOT NULL,amount NUMERIC(24,9) NOT NULL,reference TEXT,status TEXT NOT NULL DEFAULT 'posted',metadata JSONB NOT NULL DEFAULT '{}',created_at TIMESTAMPTZ DEFAULT now());
CREATE TABLE IF NOT EXISTS withdrawals(id BIGSERIAL PRIMARY KEY,user_id BIGINT REFERENCES users(id),ton_amount NUMERIC(24,9) NOT NULL,fee_ton NUMERIC(24,9) NOT NULL,net_ton NUMERIC(24,9) NOT NULL,wallet_address TEXT NOT NULL,status TEXT NOT NULL DEFAULT 'pending_review',tx_hash TEXT,created_at TIMESTAMPTZ DEFAULT now(),paid_at TIMESTAMPTZ);
CREATE TABLE IF NOT EXISTS audit_log(id BIGSERIAL PRIMARY KEY,actor_user_id BIGINT REFERENCES users(id),action TEXT NOT NULL,target_type TEXT,target_id TEXT,details JSONB NOT NULL DEFAULT '{}',created_at TIMESTAMPTZ DEFAULT now());
CREATE TABLE IF NOT EXISTS referrals(id BIGSERIAL PRIMARY KEY,referrer_id BIGINT REFERENCES users(id),referred_id BIGINT UNIQUE REFERENCES users(id),created_at TIMESTAMPTZ DEFAULT now());
CREATE INDEX IF NOT EXISTS idx_campaign_status ON campaigns(status);
CREATE INDEX IF NOT EXISTS idx_withdrawal_status ON withdrawals(status);
CREATE INDEX IF NOT EXISTS idx_ledger_user ON ledger(user_id,created_at DESC);
