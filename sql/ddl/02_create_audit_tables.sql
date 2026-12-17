CREATE TABLE IF NOT EXISTS audit.pipeline_runs (
    batch_id UUID PRIMARY KEY,

    started_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    completed_at TIMESTAMPTZ,

    status VARCHAR(20) NOT NULL
        DEFAULT 'RUNNING',

    metrics JSONB NOT NULL
        DEFAULT '{}'::JSONB,

    error_message TEXT,

    CHECK (
        status IN (
            'RUNNING',
            'SUCCESS',
            'FAILED'
        )
    )
);


CREATE TABLE IF NOT EXISTS audit.processed_files (
    file_id UUID PRIMARY KEY,

    batch_id UUID NOT NULL
        REFERENCES audit.pipeline_runs(batch_id),

    source_system VARCHAR(50) NOT NULL,

    source_country VARCHAR(3),

    feed_type VARCHAR(20) NOT NULL,

    file_name TEXT NOT NULL,

    file_hash VARCHAR(64) NOT NULL,

    source_version_timestamp TIMESTAMPTZ,

    processed_at TIMESTAMPTZ
        DEFAULT CURRENT_TIMESTAMP,

    status VARCHAR(20) NOT NULL
        DEFAULT 'REGISTERED',

    CHECK (
        feed_type IN (
            'MEMBER',
            'REDEMPTION'
        )
    ),

    CHECK (
        status IN (
            'REGISTERED',
            'LOADED',
            'PUBLISHED',
            'FAILED'
        )
    ),

    UNIQUE NULLS NOT DISTINCT (
        source_system,
        feed_type,
        file_hash,
        source_version_timestamp
    )
);