-- REVIEW SAMPLE ONLY. New empty namespace expected. PostgreSQL.
BEGIN;
-- Command fields (validate in domain, do not store secrets): query, sourceIds, window
CREATE TABLE ep_leads (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_leads(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_leads_sc ON ep_leads(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): scopeId, season, expiresAt
CREATE TABLE ep_seasons (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_seasons(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_seasons_sc ON ep_seasons(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): scopeId, numerator, denominator, weights
CREATE TABLE ep_aggregates (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_aggregates(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_aggregates_sc ON ep_aggregates(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): sourceId, paidAt, workerRef, verifiedAt
CREATE TABLE ep_job_events (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_job_events(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_job_events_sc ON ep_job_events(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): origin, destination, period, value, unit
CREATE TABLE ep_flows (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_flows(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_flows_sc ON ep_flows(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): serviceId, dependency, capacity, demand
CREATE TABLE ep_dependencies (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_dependencies(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_dependencies_sc ON ep_dependencies(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): baseline, support, recovery, capability
CREATE TABLE ep_recoveries (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_recoveries(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_recoveries_sc ON ep_recoveries(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): doi, sampleRef, period, design
CREATE TABLE ep_studies (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_studies(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_studies_sc ON ep_studies(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): groupId, offer, barrier, refusal
CREATE TABLE ep_capacities (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_capacities(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_capacities_sc ON ep_capacities(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): commit, manifest, tests, parent
CREATE TABLE ep_releases (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_releases(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_releases_sc ON ep_releases(scope_id,case_id,revision);
COMMIT;
