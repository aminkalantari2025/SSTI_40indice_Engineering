### الگوی شبه‌کد اجرای امن یک فرمان
```
session := authenticate(request)
validateStrict(command)
begin
  require authorize(session, scope, purpose, operation, activeConsent)
  claim unique receipt(scope, actor, key)
  on conflict: compare body digest; replay authorized receipt or 409
  lock case; require revision == If-Match
  load server snapshot with version, root evidence, algorithm and clock
  require same scope, case and allowed regime for all references
  if task: reserve cost before external dispatch via outbox
  if commitment: require signed decision, both approvals, active slot
  if outcome: require performed action, responsible role for kind and proof for known value
  persist domain row + case event + outbox + receipt in one transaction
  update case revision; set execution complete only after all dependent writes
commit
on error: rollback; record sanitized failure independently; return retry classification
worker: lease event -> check consent again -> idempotent consumer -> ack | retry | review
```
