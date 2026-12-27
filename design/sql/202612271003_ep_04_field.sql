-- REVIEW SAMPLE ONLY. New empty namespace expected. PostgreSQL.
BEGIN;
-- Command fields (validate in domain, do not store secrets): kind, slot, consentId, expiresAt
CREATE TABLE ep_intents (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_intents(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_intents_sc ON ep_intents(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): intentId, slot, decisionId, approvals, dueAt
CREATE TABLE ep_commitments (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_commitments(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), slot_id uuid NOT NULL, decision_id uuid NOT NULL, due_at timestamptz NOT NULL, CHECK(regime='field')
);
CREATE INDEX ep_commitments_sc ON ep_commitments(scope_id,case_id,revision);
CREATE UNIQUE INDEX ep_one_slot ON ep_commitments(scope_id,slot_id) WHERE status IN ('held','approved');
-- Command fields (validate in domain, do not store secrets): optionId, authority, reason, dissent, reviewId
CREATE TABLE ep_decisions (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_decisions(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), option_id uuid NOT NULL REFERENCES ep_options(id), authority_id uuid NOT NULL, reason text NOT NULL, dissent jsonb NOT NULL, CHECK(regime='field')
);
CREATE INDEX ep_decisions_sc ON ep_decisions(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): actionId, memberRef, kind, state, proofId
CREATE TABLE ep_outcomes (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_outcomes(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), action_id uuid NOT NULL, member_ref uuid NOT NULL, kind text NOT NULL CHECK(kind IN ('assistance','receipt')), state text NOT NULL CHECK(state IN ('yes','no','unknown')), proof_id uuid REFERENCES ep_evidence(id), CHECK(state='unknown' OR proof_id IS NOT NULL), UNIQUE(case_id,member_ref,action_id,kind,revision), CHECK(regime='field')
);
CREATE INDEX ep_outcomes_sc ON ep_outcomes(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): memberRef, proposalId, decisionId, influence
CREATE TABLE ep_voice_events (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_voice_events(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_voice_events_sc ON ep_voice_events(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): memberRef, baseline, followup, evidenceId
CREATE TABLE ep_transfers (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_transfers(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_transfers_sc ON ep_transfers(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): 
CREATE TABLE ep_actions (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_actions(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object'), commitment_id uuid NOT NULL REFERENCES ep_commitments(id), CHECK(regime='field')
);
CREATE INDEX ep_actions_sc ON ep_actions(scope_id,case_id,revision);
-- Command fields (validate in domain, do not store secrets): 
CREATE TABLE ep_lessons (
 id uuid PRIMARY KEY, scope_id uuid NOT NULL, case_id uuid NOT NULL, owner_id uuid NOT NULL,
 operation_id uuid NOT NULL, transaction_id uuid NOT NULL, revision bigint NOT NULL CHECK (revision>0),
 observed_at timestamptz, recorded_at timestamptz NOT NULL DEFAULT now(),
 valid_from timestamptz, valid_to timestamptz, CHECK(valid_to IS NULL OR valid_from IS NULL OR valid_to>valid_from),
 purpose text NOT NULL, sensitivity text NOT NULL, provenance jsonb NOT NULL, status text NOT NULL,
 regime text NOT NULL CHECK(regime IN ('field','simulation','test')), supersedes uuid REFERENCES ep_lessons(id),
 payload jsonb NOT NULL CHECK(jsonb_typeof(payload)='object')
);
CREATE INDEX ep_lessons_sc ON ep_lessons(scope_id,case_id,revision);
ALTER TABLE ep_commitments ADD FOREIGN KEY (decision_id) REFERENCES ep_decisions(id);
ALTER TABLE ep_outcomes ADD FOREIGN KEY (action_id) REFERENCES ep_actions(id);
ALTER TABLE ep_intents ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_commitments ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_decisions ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_outcomes ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_voice_events ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_transfers ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_actions ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
ALTER TABLE ep_lessons ADD FOREIGN KEY (case_id) REFERENCES ep_cases(id);
COMMIT;
