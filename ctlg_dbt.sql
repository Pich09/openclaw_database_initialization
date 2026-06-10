--catalog system

CREATE TABLE mcp_inventory (
    inventory_id        BIGINT NOT NULL,
    inventory_id_resets INTEGER NOT NULL,
    external_no_masked  VARCHAR(30),
    external_id_type    INTEGER,
    state               BIGINT NOT NULL,
    status_id           BIGINT NOT NULL
);

CREATE TABLE mcp_inventory_status (
    status_id     NUMERIC(10) NOT NULL,
    language_code NUMERIC(6) NOT NULL,
    short_display VARCHAR(15) NOT NULL,
    display_value VARCHAR(240) NOT NULL
);
