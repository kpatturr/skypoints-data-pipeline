CREATE TABLE IF NOT EXISTS core.member_identity_map (
    source_system VARCHAR(50) NOT NULL,

    source_member_id VARCHAR(18) NOT NULL,

    global_member_id UUID NOT NULL,

    created_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (
        source_system,
        source_member_id
    ),

    UNIQUE (
        source_system,
        source_member_id,
        global_member_id
    )
);


CREATE TABLE IF NOT EXISTS core.members_current (
    LIKE staging.members
        INCLUDING DEFAULTS
        INCLUDING CONSTRAINTS,

    global_member_id UUID PRIMARY KEY,

    FOREIGN KEY (raw_id)
        REFERENCES staging.members(raw_id),

    FOREIGN KEY (
        source_system,
        source_member_id,
        global_member_id
    )
        REFERENCES core.member_identity_map (
            source_system,
            source_member_id,
            global_member_id
        ),

    UNIQUE (global_member_id, country)
);


CREATE INDEX IF NOT EXISTS idx_identity_global_id
ON core.member_identity_map (global_member_id);