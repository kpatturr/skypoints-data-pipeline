CREATE TABLE IF NOT EXISTS raw.members (
    raw_id BIGINT GENERATED ALWAYS
        AS IDENTITY PRIMARY KEY,

    file_id UUID NOT NULL
        REFERENCES audit.processed_files(file_id),

    record_number BIGINT NOT NULL,

    payload JSONB NOT NULL,

    ingested_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (file_id, record_number)
);


CREATE TABLE IF NOT EXISTS raw.redemptions (
    raw_id BIGINT GENERATED ALWAYS
        AS IDENTITY PRIMARY KEY,

    file_id UUID NOT NULL
        REFERENCES audit.processed_files(file_id),

    record_number BIGINT NOT NULL,

    payload TEXT NOT NULL,

    ingested_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (file_id, record_number)
);