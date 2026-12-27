-- REVIEW SAMPLE ONLY. New empty namespace expected. PostgreSQL.
BEGIN;
-- Command fields (validate in domain, do not store secrets): groupName, groupType, mandate, evidenceId
CREATE TABLE ep_groups (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_groups(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_groups_sc ON ep_groups(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): edgeId, cohort, fromTime, toTime, reason
CREATE TABLE ep_barriers (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_barriers(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_barriers_sc ON ep_barriers(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): snapshotId, cohort, capital, stage
CREATE TABLE ep_profiles (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_profiles(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_profiles_sc ON ep_profiles(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): definitionId, values, unit, cohort, algorithm
CREATE TABLE ep_snapshots (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_snapshots(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_snapshots_sc ON ep_snapshots(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): hypothesisId, mechanism, proposer, cost, stopRule
CREATE TABLE ep_options (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_options(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_options_sc ON ep_options(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): snapshotId, assumptions, seed, optionId
CREATE TABLE ep_scenarios (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_scenarios(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), CHECK(regime='simulation')
);
CREATE INDEX ep_scenarios_sc ON ep_scenarios(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): profileId, prediction, alternative, falsifier
CREATE TABLE ep_hypotheses (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_hypotheses(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_hypotheses_sc ON ep_hypotheses(scope_id,case_id,revision);
ALTER TABLE ep_groups ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_barriers ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_profiles ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_snapshots ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_options ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_scenarios ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_hypotheses ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
COMMIT;
