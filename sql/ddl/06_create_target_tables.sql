CREATE TABLE IF NOT EXISTS target.members (
    LIKE core.members_current
        INCLUDING DEFAULTS
        INCLUDING CONSTRAINTS,

    PRIMARY KEY (
        global_member_id,
        country
    ),

    FOREIGN KEY (
        global_member_id,
        country
    )
        REFERENCES core.members_current (
            global_member_id,
            country
        )
        DEFERRABLE INITIALLY DEFERRED

) PARTITION BY LIST (country);


CREATE TABLE IF NOT EXISTS target.table_australia
PARTITION OF target.members
FOR VALUES IN ('AUS');


CREATE TABLE IF NOT EXISTS target.table_usa
PARTITION OF target.members
FOR VALUES IN ('USA');


CREATE TABLE IF NOT EXISTS target.table_india
PARTITION OF target.members
FOR VALUES IN ('IND');


CREATE TABLE IF NOT EXISTS target.redemptions (
    LIKE staging.redemptions
        INCLUDING DEFAULTS
        INCLUDING CONSTRAINTS,

    global_member_id UUID
        REFERENCES core.members_current (
            global_member_id
        ),

    PRIMARY KEY (
        partner,
        txn_id
    ),

    FOREIGN KEY (
        raw_id,
        transaction_index
    )
        REFERENCES staging.redemptions (
            raw_id,
            transaction_index
        )
);