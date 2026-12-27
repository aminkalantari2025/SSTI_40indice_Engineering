-- REVIEW SAMPLE ONLY. New empty namespace expected. PostgreSQL.
BEGIN;
-- Command fields (validate in domain, do not store secrets): scopeId, goal, caseRef, revision
CREATE TABLE ep_cases (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_cases(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_cases_sc ON ep_cases(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): rootId, narrative, observedAt, receivedAt
CREATE TABLE ep_claims (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_claims(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), root_id uuid NOT NULL, narrative text NOT NULL
);
CREATE INDEX ep_claims_sc ON ep_claims(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): claimId, sourceId, locator, scale, license, confidence
CREATE TABLE ep_evidence (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_evidence(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), claim_id uuid NOT NULL REFERENCES ep_claims(id), source_id uuid NOT NULL, locator text NOT NULL CHECK(length(locator)>0)
);
CREATE INDEX ep_evidence_sc ON ep_evidence(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): operationId, requestHash, expectedRevision
CREATE TABLE ep_receipts (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_receipts(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), request_hash text NOT NULL, UNIQUE(scope_id,owner_id,operation_id)
);
CREATE INDEX ep_receipts_sc ON ep_receipts(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): manifest, counts, checksum, sourceVersion
CREATE TABLE ep_imports (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_imports(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_imports_sc ON ep_imports(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): eventId, cursor, consumer
CREATE TABLE ep_outbox (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_outbox(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), event_id uuid NOT NULL UNIQUE, attempts integer NOT NULL DEFAULT 0, next_at timestamptz
);
CREATE INDEX ep_outbox_sc ON ep_outbox(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): roleId, agentId, cycles, deadline, tool
CREATE TABLE ep_tasks (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_tasks(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_tasks_sc ON ep_tasks(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): taskId, estimate, dailyLimit, spent
CREATE TABLE ep_budgets (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_budgets(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_budgets_sc ON ep_budgets(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): evidenceId, basis, changedAt
CREATE TABLE ep_appeals (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_appeals(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_appeals_sc ON ep_appeals(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): artifactId, author, reviewer, role, reason
CREATE TABLE ep_reviews (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_reviews(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), author_id uuid NOT NULL, reviewer_id uuid NOT NULL, author_role text NOT NULL, reviewer_role text NOT NULL, CHECK(author_id<>reviewer_id AND author_role<>reviewer_role)
);
CREATE INDEX ep_reviews_sc ON ep_reviews(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): 
CREATE TABLE ep_case_events (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_case_events(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), UNIQUE(case_id,revision)
);
CREATE INDEX ep_case_events_sc ON ep_case_events(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): 
CREATE TABLE ep_consents (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_consents(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_consents_sc ON ep_consents(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): 
CREATE TABLE ep_sources (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_sources(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_sources_sc ON ep_sources(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): 
CREATE TABLE ep_tasks_log (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_tasks_log(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_tasks_log_sc ON ep_tasks_log(scope_id,case_id,revision);
ALTER TABLE ep_evidence ADD FOREIGN KEY (source_id) REFERENCES ep_sources(id);
ALTER TABLE ep_claims ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_evidence ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_receipts ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_imports ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_outbox ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_tasks ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_budgets ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_appeals ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_reviews ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_case_events ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_consents ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_sources ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_tasks_log ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
COMMIT;
