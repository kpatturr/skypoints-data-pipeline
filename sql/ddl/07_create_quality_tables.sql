CREATE TABLE IF NOT EXISTS quality.rejected_records (
    rejection_id BIGINT GENERATED ALWAYS
        AS IDENTITY PRIMARY KEY,

    raw_member_id BIGINT
        REFERENCES raw.members(raw_id),

    raw_redemption_id BIGINT
        REFERENCES raw.redemptions(raw_id),

    transaction_index INTEGER,

    error_code VARCHAR(100) NOT NULL,

    error_message TEXT NOT NULL,

    rejected_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    CHECK (
        num_nonnulls(
            raw_member_id,
            raw_redemption_id
        ) = 1
    ),

    UNIQUE NULLS NOT DISTINCT (
        raw_member_id,
        raw_redemption_id,
        transaction_index,
        error_code
    )
);