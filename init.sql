-- Schema initialization for SQL Assessment
-- This file runs automatically when the Docker container starts

-- Buyers: Companies that purchase leads
CREATE TABLE buyers (
    buyer_id        VARCHAR(8) PRIMARY KEY,
    name      TEXT NOT NULL,
    status    TEXT NOT NULL CHECK (status IN ('active', 'inactive')),
    balance   INTEGER NOT NULL DEFAULT 0
);

-- Campaigns: Standing orders for leads with targeting criteria
CREATE TABLE campaigns (
    campaign_id       BIGSERIAL PRIMARY KEY,
    buyer_id          VARCHAR(8) NOT NULL REFERENCES buyers(buyer_id),
    unit_price        SMALLINT NOT NULL,
    quantity          SMALLINT NOT NULL,
    campaign_status   TEXT NOT NULL CHECK (campaign_status IN ('active', 'paused', 'expired', 'canceled', 'fulfilled')),
    targeting_states  TEXT[]  -- NULL means all states
);

-- Leads: Qualified prospects from web funnels
CREATE TABLE leads (
    lead_id    VARCHAR(9) PRIMARY KEY,
    state      TEXT NOT NULL,
    is_test    BOOLEAN NOT NULL DEFAULT FALSE
);

-- Purchases: Records of leads sold to buyers
CREATE TABLE purchases (
    purchase_id   BIGSERIAL PRIMARY KEY,
    lead_id       VARCHAR(9) NOT NULL REFERENCES leads(lead_id),
    campaign_id   BIGINT NOT NULL REFERENCES campaigns(campaign_id),
    price         INTEGER NOT NULL,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Dispositions: Buyer's engagement tracking for purchased leads
CREATE TABLE dispositions (
    disposition_id         SERIAL PRIMARY KEY,
    buyer_id               VARCHAR(8) NOT NULL REFERENCES buyers(buyer_id),
    purchase_id            BIGINT REFERENCES purchases(purchase_id),
    phone_number           VARCHAR(10) NOT NULL,
    disposition_status     TEXT NOT NULL CHECK (disposition_status IN ('contacted', 'working', 'converted', 'disconnected', 'disqualified')),
    contacted_at           TIMESTAMPTZ,
    converted_at           TIMESTAMPTZ,
    conversion_value       INTEGER,
    created_at             TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Create indexes for better query performance
CREATE INDEX idx_purchases_created_at ON purchases(created_at);
CREATE INDEX idx_purchases_campaign_id ON purchases(campaign_id);
CREATE INDEX idx_dispositions_purchase_id ON dispositions(purchase_id);
CREATE INDEX idx_campaigns_buyer_id ON campaigns(buyer_id);

-- Seed data: Buyers
INSERT INTO buyers (buyer_id, name, status, balance) VALUES
    ('BUY001', 'Acme Insurance', 'active', 500000),
    ('BUY002', 'Best Leads Co', 'active', 250000),
    ('BUY003', 'Quick Quote Inc', 'active', 100000),
    ('BUY004', 'Inactive Corp', 'inactive', 50000),
    ('BUY005', 'New Buyer LLC', 'active', 75000);

-- Seed data: Campaigns
INSERT INTO campaigns (campaign_id, buyer_id, unit_price, quantity, campaign_status, targeting_states) VALUES
    (1001, 'BUY001', 5000, 100, 'active', ARRAY['CA', 'TX', 'FL']),
    (1002, 'BUY001', 3500, 50, 'active', ARRAY['NY', 'NJ']),
    (1003, 'BUY002', 4500, 75, 'active', NULL),  -- NULL = all states
    (1004, 'BUY002', 3000, 0, 'active', ARRAY['CA']),  -- No quantity remaining
    (1005, 'BUY003', 4000, 25, 'paused', ARRAY['TX']),  -- Paused campaign
    (1006, 'BUY003', 5500, 30, 'active', ARRAY['CA', 'AZ', 'NV']),
    (1007, 'BUY005', 2500, 200, 'active', ARRAY['FL', 'GA']);

-- Reset sequence for campaigns
SELECT setval('campaigns_campaign_id_seq', 1007);

-- Seed data: Leads (500 leads, first 20 are test leads)
INSERT INTO leads (lead_id, state, is_test)
SELECT
    'L' || LPAD(i::text, 8, '0'),
    (ARRAY['CA', 'TX', 'FL', 'NY', 'NJ', 'AZ', 'NV', 'GA', 'WA', 'OR'])[1 + floor(random() * 10)::int],
    i <= 20  -- First 20 are test leads
FROM generate_series(1, 500) AS i;

-- Seed data: Purchases (distributed over last 8 months)
DO $$
DECLARE
    v_purchase_id INTEGER := 1;
    v_month_offset INTEGER;
    v_buyer_campaign RECORD;
    v_num_purchases INTEGER;
    v_lead_record RECORD;
    v_price INTEGER;
    v_created_at TIMESTAMPTZ;
BEGIN
    FOR v_month_offset IN 0..7 LOOP
        FOR v_buyer_campaign IN
            SELECT * FROM (VALUES
                (1001, 'BUY001'), (1002, 'BUY001'),
                (1003, 'BUY002'),
                (1006, 'BUY003'),
                (1007, 'BUY005')
            ) AS t(campaign_id, buyer_id)
        LOOP
            -- Random number of purchases per month (5-25)
            v_num_purchases := 5 + floor(random() * 21)::int;

            FOR i IN 1..v_num_purchases LOOP
                -- Get a random lead
                SELECT * INTO v_lead_record FROM leads ORDER BY random() LIMIT 1;

                -- Random price between 2000-6000
                v_price := 2000 + floor(random() * 4001)::int;

                -- Random day within the month
                v_created_at := NOW() - (v_month_offset || ' months')::interval - (floor(random() * 28) || ' days')::interval;

                INSERT INTO purchases (lead_id, campaign_id, price, created_at)
                VALUES (v_lead_record.lead_id, v_buyer_campaign.campaign_id, v_price, v_created_at);

                v_purchase_id := v_purchase_id + 1;
            END LOOP;
        END LOOP;
    END LOOP;
END $$;

-- Seed data: Dispositions (80% of purchases have a disposition)
INSERT INTO dispositions (buyer_id, purchase_id, phone_number, disposition_status, contacted_at, converted_at, conversion_value, created_at)
SELECT
    c.buyer_id,
    p.purchase_id,
    LPAD((200 + floor(random() * 800)::int)::text || (1000000 + floor(random() * 9000000)::int)::text, 10, '0'),
    status_data.status,
    p.created_at,
    CASE WHEN status_data.status = 'converted' THEN p.created_at ELSE NULL END,
    CASE WHEN status_data.status = 'converted' THEN 50000 + floor(random() * 150001)::int ELSE NULL END,
    p.created_at
FROM purchases p
JOIN campaigns c ON c.campaign_id = p.campaign_id
CROSS JOIN LATERAL (
    SELECT (ARRAY['contacted', 'working', 'converted', 'disconnected', 'disqualified'])[
        1 + floor(random() * 5)::int
    ] AS status
) AS status_data
WHERE random() < 0.8;  -- 80% of purchases get a disposition

-- Output summary
DO $$
DECLARE
    v_buyers INTEGER;
    v_campaigns INTEGER;
    v_leads INTEGER;
    v_purchases INTEGER;
    v_dispositions INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_buyers FROM buyers;
    SELECT COUNT(*) INTO v_campaigns FROM campaigns;
    SELECT COUNT(*) INTO v_leads FROM leads;
    SELECT COUNT(*) INTO v_purchases FROM purchases;
    SELECT COUNT(*) INTO v_dispositions FROM dispositions;

    RAISE NOTICE '✓ Database seeded successfully';
    RAISE NOTICE '  - % buyers', v_buyers;
    RAISE NOTICE '  - % campaigns', v_campaigns;
    RAISE NOTICE '  - % leads', v_leads;
    RAISE NOTICE '  - % purchases', v_purchases;
    RAISE NOTICE '  - % dispositions', v_dispositions;
END $$;
