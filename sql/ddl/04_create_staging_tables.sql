CREATE TABLE IF NOT EXISTS staging.members (
    raw_id BIGINT PRIMARY KEY
        REFERENCES raw.members(raw_id),

    source_system VARCHAR(50) NOT NULL,

    source_member_id VARCHAR(18) NOT NULL,

    member_name VARCHAR(255) NOT NULL,

    enrollment_date DATE NOT NULL,

    last_flight_date DATE,

    tier_code VARCHAR(5),

    agent_name VARCHAR(255),

    state VARCHAR(5),

    country VARCHAR(3) NOT NULL,

    postcode VARCHAR(20),

    dob DATE,

    is_active VARCHAR(1),

    member_type VARCHAR(20),

    age INTEGER,

    stale_member BOOLEAN,

    as_of_date DATE NOT NULL,

    source_record_timestamp TIMESTAMPTZ,

    CHECK (
        country IN ('AUS', 'USA', 'IND')
    ),

    CHECK (
        age IS NULL OR age >= 0
    ),

    CHECK (
        LENGTH(TRIM(member_name)) > 0
    ),

    CHECK (
        LENGTH(TRIM(source_member_id)) > 0
    )
);


CREATE TABLE IF NOT EXISTS staging.redemptions (
    raw_id BIGINT NOT NULL
        REFERENCES raw.redemptions(raw_id),

    transaction_index INTEGER NOT NULL,

    member_reference VARCHAR(18) NOT NULL,

    feed_date DATE NOT NULL,

    txn_id VARCHAR(50) NOT NULL,

    txn_date DATE NOT NULL,

    partner VARCHAR(255) NOT NULL,

    miles_redeemed BIGINT NOT NULL,

    status VARCHAR(30) NOT NULL,

    PRIMARY KEY (
        raw_id,
        transaction_index
    ),

    CHECK (transaction_index >= 0),

    CHECK (miles_redeemed >= 0)
);