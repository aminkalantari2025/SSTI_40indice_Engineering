-- REVIEW SAMPLE ONLY. New empty namespace expected. PostgreSQL.
BEGIN;
-- Command fields (validate in domain, do not store secrets): challengeId, proof, channel
CREATE TABLE ep_sessions (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_sessions(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_sessions_sc ON ep_sessions(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): subject, operation, scopeId, purpose, consentId
CREATE TABLE ep_grants (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_grants(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_grants_sc ON ep_grants(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): legacyCityId, districtId, relation, validFrom, validTo
CREATE TABLE ep_scope_memberships (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_scope_memberships(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_scope_memberships_sc ON ep_scope_memberships(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): namespace, code, unit, direction, formula, version
CREATE TABLE ep_definitions (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_definitions(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_definitions_sc ON ep_definitions(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): baseVersion, changes, reviewId
CREATE TABLE ep_versions (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_versions(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_versions_sc ON ep_versions(scope_id,case_id,revision);
COMMIT;
