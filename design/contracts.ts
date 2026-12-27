export type Id=string
export type Result='yes'|'no'|'unknown'
export interface Context {subject:Id; scopeId:Id; purpose:string; caseRef?:Id; operationId:Id; policyVersion:string; expectedRevision:number}
export interface Evidence {sourceId:Id; claimId:Id; locator:string; observedAt:string; recordedAt:string; rootId:Id; regime:'field'|'simulation'|'test'; status:'pending'|'verified'|'disputed'|'withdrawn'}
export interface Run {algorithmVersion:string; snapshotId:Id; clock:string; seed:number; status:'running'|'blocked'|'completed'|'failed'}
export interface Decision {optionId:Id; reviewId:Id; authority:Id; dissent:string[]; reason:string}
export type Outcome={actionId:Id; memberRef:Id; kind:'assistance'|'receipt'} & ({state:'unknown';proofId:null}|{state:'yes'|'no';proofId:Id})
export interface AgentContext {architecture_role_id:Id;runtime_agent_id:Id;taskId:Id;budget:number;expiresAt:string;tools:readonly string[]}
export interface Commands {
  resolveMembership(context:Context, payload:{legacyCityId:string; districtId:string; relation:string; validFrom:string; validTo:string}): Promise<{scopeId:string; boundaryRevision:string}>
  appendClaim(context:Context, payload:{rootId:string; narrative:string; observedAt:string; receivedAt:string}): Promise<{claimId:string; revision:number}>
  verifyEvidence(context:Context, payload:{claimId:string; sourceId:string; locator:string; scale:string; license:string; confidence:number}): Promise<{evidenceId:string; verdict:string}>
  bindDefinition(context:Context, payload:{namespace:string; code:string; unit:string; direction:string; formula:string; version:string}): Promise<{definitionId:string}>
  verifyGroup(context:Context, payload:{groupName:string; groupType:string; mandate:string; evidenceId:string}): Promise<{groupId:string; status:string}>
  recordBarrier(context:Context, payload:{edgeId:string; cohort:string; fromTime:string; toTime:string; reason:string}): Promise<{barrierId:string; passable:string}>
  profileByGroup(context:Context, payload:{snapshotId:string; cohort:string; capital:string; stage:string}): Promise<{profileId:string; missing:string[]}>
  scoreSnapshot(context:Context, payload:{definitionId:string; values:Array<number|null>; unit:string; cohort:string; algorithm:string}): Promise<{snapshotId:string; score:string}>
  proposeOption(context:Context, payload:{hypothesisId:string; mechanism:string; proposer:string; cost:string; stopRule:string}): Promise<{optionId:string}>
  submitIntent(context:Context, payload:{kind:string; slot:string; consentId:string; expiresAt:string}): Promise<{intentId:string; receipt:string}>
  reserveSlot(context:Context, payload:{intentId:string; slot:string; decisionId:string; approvals:string[]; dueAt:string}): Promise<{commitmentId:string}>
  simulate(context:Context, payload:{snapshotId:string; assumptions:Record<string, unknown>; seed:number; optionId:string}): Promise<{scenarioId:string; range:string}>
  recordDecision(context:Context, payload:{optionId:string; authority:string; reason:string; dissent:string[]; reviewId:string}): Promise<{decisionId:string; state:string}>
  recordOutcome(context:Context, payload:Outcome): Promise<{outcomeId:string; totals:Record<string, unknown>}>
  recordInfluence(context:Context, payload:{memberRef:string; proposalId:string; decisionId:string; influence:string}): Promise<{voiceId:string}>
  verifyChallenge(context:Context, payload:{challengeId:string; proof:string; channel:string}): Promise<{sessionRef:string}>
  authorize(context:Context, payload:{subject:string; operation:string; scopeId:string; purpose:string; consentId:string}): Promise<{allow:boolean; policyVersion:string}>
  collectLeads(context:Context, payload:{query:string; sourceIds:string[]; window:string}): Promise<{leadId:string}>
  permitTask(context:Context, payload:{roleId:string; agentId:string; cycles:number; deadline:string; tool:string}): Promise<{taskId:string; permit:string}>
  challengeHypothesis(context:Context, payload:{profileId:string; prediction:string; alternative:string; falsifier:string}): Promise<{hypothesisId:string}>
  reopenAffected(context:Context, payload:{evidenceId:string; basis:string; changedAt:string}): Promise<{caseRefs:string}>
  resolveSeason(context:Context, payload:{scopeId:string; season:string; expiresAt:string}): Promise<{activeOffers:string}>
  aggregateCoverage(context:Context, payload:{scopeId:string; numerator:number; denominator:number; weights:Record<string, unknown>}): Promise<{rate:string; coverage:string}>
  linkEmployment(context:Context, payload:{sourceId:string; paidAt:string; workerRef:string; verifiedAt:string}): Promise<{jobs:string; unknown:string}>
  balanceFlows(context:Context, payload:{origin:string; destination:string; period:string; value:number; unit:string}): Promise<{balance:string; residual:string}>
  checkMargin(context:Context, payload:{serviceId:string; dependency:string; capacity:number; demand:number}): Promise<{margin:string; warning:string}>
  compareRecovery(context:Context, payload:{baseline:string; support:string; recovery:string; capability:string}): Promise<{change:string; caveat:string}>
  commitOnce(context:Context, payload:{operationId:string; requestHash:string; expectedRevision:number}): Promise<{receipt:string; revision:number}>
  readCase(context:Context, payload:{scopeId:string; goal:string; caseRef:string; revision:number}): Promise<{caseRef:string; views:string[]}>
  reconcileSchema(context:Context, payload:{manifest:Record<string, unknown>; counts:string; checksum:string; sourceVersion:string}): Promise<{mismatches:string[]}>
  replayEvent(context:Context, payload:{eventId:string; cursor:string; consumer:string}): Promise<{ack:boolean}>
  publishRevision(context:Context, payload:{baseVersion:string; changes:string; reviewId:string}): Promise<{version:string}>
  reserveBudget(context:Context, payload:{taskId:string; estimate:number; dailyLimit:number; spent:number}): Promise<{reservationId:string}>
  assessTransfer(context:Context, payload:{memberRef:string; baseline:string; followup:string; evidenceId:string}): Promise<{transferState:string}>
  dedupeStudy(context:Context, payload:{doi:string; sampleRef:string; period:string; design:string}): Promise<{studyId:string; overlaps:string[]}>
  classifyIdle(context:Context, payload:{groupId:string; offer:string; barrier:string; refusal:string}): Promise<{idleReason:string}>
  approveReview(context:Context, payload:{artifactId:string; author:string; reviewer:string; role:string; reason:string}): Promise<{reviewId:string}>
  registerBuild(context:Context, payload:{commit:string; manifest:Record<string, unknown>; tests:string[]; parent:string}): Promise<{releaseId:string}>
}
