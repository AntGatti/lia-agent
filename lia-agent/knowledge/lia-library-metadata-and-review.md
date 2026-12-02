# Proposed LIA library metadata, status and review controls

## Status: proposal only

Metadata/status fields summarize the proposal in `project/SHAREPOINT_LIA_REGISTRY.md`; its implementation narrative is being revised separately. This note records the approved target behavior, not evidence that any SharePoint site, `LIA Assessments` library, column, view, permission, agent capability, integration, or date gate is configured or available. Confirm all details with Privacy and Microsoft 365 administrators and validate them in the tenant before relying on them. A metadata proposal is not live registry data and cannot establish assessment coverage.

The target experience is for the SharePoint agent to create and save a DOCX that preserves the approved original template and its question structure, then write the proposed metadata directly. This is a desired behavior, not a verified capability. Do not propose a Power Automate or JSON handoff. The library proposal uses one assessment document library as the registry: each assessment revision is a DOCX with metadata on the file. The existing supporting-document location and access also need tenant verification. Views are convenience, not security controls.

## Proposed metadata

Requiredness below is a proposed workflow gate, not necessarily a SharePoint required-column setting. Populate available values when creating a draft and enforce completeness before review/confirmation. Dates are date-only; people must resolve to tenant identities.

| Column | Proposed type | Proposed required point | Meaning |
|---|---|---|---|
| Assessment ID | Single line of text | Before draft is available | Stable across revisions; use a concurrency-safe unique identifier, not a count of existing files. |
| Revision ID | Single line of text | Before draft is available | Unique revision identifier, such as a GUID. |
| Revision number | Number | Before draft is available | Human-readable revision number allocated safely per assessment. |
| Title | Single line of text | Before review | Name of the processing activity. |
| Region | Multi-value choice | Before review | Proposed choices include EU, UK, Italy, Belgium, Germany, France, Spain, Global, EMEA and Other. Validate scope and overlapping values; explain Other in the assessment. |
| Department | Single line of text | Before review | Department responsible for processing. |
| Owner | Person | Before review | Coordinator responsible for the assessment and future review. |
| Review status | Choice | Before draft is available | Proposed values: Draft, Ready for review, Changes requested, Confirmed, Superseded, Archived. Only an authorized human/workflow may confirm. |
| Reviewer | Person | Before confirmation | Privacy Counsel or other authorized reviewer. |
| Assessment date | Date | Before review | Date draft assessment is completed and submitted, not its start date. |
| Confirmation date | Date | On confirmation | Date the authorized reviewer confirmed the exact revision. |
| Next review due | Date | On confirmation | Maximum of assessment date + 365 days, or an earlier date required by reviewer. |
| LI outcome | Choice | On confirmation | Yes, No, or Undetermined while drafting. A confirmed No is a negative conclusion, not permission to process on legitimate interests. |
| DPIA screening | Choice | Before confirmation | Not assessed, Required, or Not required; retain evidence/owner and a DPIA link when applicable. Escalate uncertainty. |
| RoPA reference | Text or hyperlink | If applicable | Reference to the processing record; flag missing information. |
| Review notes | Multiple lines | On changes requested | Reviewer feedback and actions; avoid unnecessary sensitive information. |
| Confirmed version | Single line of text | On confirmation | SharePoint version or another verified reference to the exact reviewed revision, recorded by an authorized reviewer. |
| Approval record reference | Text or hyperlink | On confirmation | Durable record of reviewer, decision, time and confirmed version. |

Use built-in Name, Modified, Modified By, file link and version history rather than duplicate columns. An approval record applies to one unchanged revision; editing metadata must not imply new content was approved.

## Proposed lifecycle and required human review

- **Draft:** New or amended assessment. Missing facts and answers remain explicitly Unknown/Needs review.
- **Ready for review:** Coordinator has checked the intake, mandatory fields and each template question; unanswered items are explicit and a reviewer is assigned. This is not approval.
- **Changes requested:** Human reviewer returns comments; coordinator revises and resubmits. Approval of an earlier version does not carry forward.
- **Confirmed:** Authorized human explicitly confirms a specific, unchanged revision. An Undetermined LI outcome cannot be confirmed. Confirmation does not establish coverage for a different activity, scope or region.
- **Superseded:** A prior confirmed revision is replaced only after a new revision is confirmed.
- **Archived:** No longer in use, retained under applicable policy.

For review, create a new document revision with the same Assessment ID and a new Revision ID. The old revision is not superseded until its replacement is confirmed. Whether an old assessment remains suitable for processing during review is a legal decision, not an automatic assurance. The agent cannot approve, self-approve, set Confirmed or claim a workflow performed any lifecycle action.

Direct document and metadata actions are permitted only if the actual agent runtime supports the exact action, the approved destination and permissions are configured, and the user has reviewed the draft's full question coverage, answer/gap statuses and metadata and explicitly confirmed the exact save. Confirm action results rather than assuming success. If those conditions are not met, provide reviewable content accounting for every template question and decision field, state which are answered versus gaps, say that no DOCX or library record was created, and identify the missing capability or authorization. Never imply all questions are answered while gaps remain.

## Mandatory annual review and current-coverage gate

The proposal sets the next review due date at human confirmation to assessment date + **365 days maximum**, or an earlier reviewer-set date. This is 365 days, not a calendar year. The due date is inclusive; the following day is overdue in the agreed site time zone. Missing/invalid dates or unverified confirmation are not current. Confirm the site time zone before implementation.

Annual review and escalation are mandatory. The target is reminders to the owner and reviewer 30 and 7 days before the deadline, on the due date and weekly when overdue. Whether native SharePoint rules or another approved non-Power-Automate capability can do this reliably is unverified; no scheduler is assumed. Until verified, the privacy team must use due/overdue views and maintain a manual reminder/escalation process. Reminders do not replace the current-status check. A new review requires fresh human confirmation before a new date can be set; do not auto-renew or merely edit the date. Earlier review is needed when relevant processing, guidance or circumstances change.

**Gate:** Every consumer claiming current assessment coverage must check the actual due date and confirmation, scope, region and LI outcome. Overdue, missing-date, unconfirmed or otherwise unverifiable assessments must not be presented as current coverage. A confirmed No remains a negative outcome. A view, reminder, status label or agent instruction alone cannot enforce this gate. External processing systems require their own integration if processing is to be gated; this proposal does not stop processing. If a consumer cannot be connected to a deterministic gate, show the limitation and do not claim enforcement.

An agent without a configured, verified live integration and deterministic date gate must not report registry coverage or say a record is current based on this design note. Instructions alone cannot enforce the mandatory review or coverage gate. If runtime enforcement is unavailable, explicitly flag that limitation; if the user supplies a record and dates, the agent can explain the proposed rule against those supplied facts, clearly stating what it cannot verify.

## Proposed views

| View | Proposed filter | Useful columns |
|---|---|---|
| Needs human review | Ready for review | Title, region, owner, reviewer, assessment date, revision |
| Changes requested | Changes requested | Title, owner, reviewer, review notes, modified |
| Confirmed current | Confirmed and next review due on/after today | Title, region, LI outcome, owner, confirmation date, next review due |
| Drafts | Draft | Title, owner, modified, DPIA screening |
| Reviews due | Confirmed and next review due within 30 days, including overdue | Title, owner, next review due, region |
| Overdue / invalid date | Confirmed and due date before today or missing | Title, owner, reviewer, next review due |
| By region / history | Group or filter by region and Assessment ID | Status, revision, outcome, dates |

A view filter must be tested for date/time-zone behavior and is never an access-control boundary. A Confirmed/No assessment is visible for audit but not positive coverage. A missing search result does not prove that no assessment exists.

## Security and implementation limits

Before any implementation, validate least-privilege site/library/intake permissions, retention and cleanup, audit, version history, licensing, authorized identities and administrator exceptions. Restrict intake data. Do not rely on a view, editable status column, agent instruction or claimed identity to enforce security or approval.

Approval must refer to the exact reviewed revision. Record and verify the SharePoint version when submitting and confirming; if content changed, require resubmission. Prevent edits between the final check and confirmation with an enforced lock or equivalent version control, and prove it. Lock confirmed files and approval fields with enforced permissions and an authorized human review process; test edit invalidation, concurrent submissions, retries, partial failures and privileged access. If protections cannot be enforced, do not claim approval is tamper-proof; require another approved design.

The supplied DOCX has shared blank answer cells and the proposed mapping accounts for each question. Any direct runtime action must be proven to preserve the approved template, account for every question, save to the intended library and write correct metadata. Do not equate every question being addressed with every question being answered: Unknown remains a gap, and a draft with gaps is not fully answered. Verify the exact template version, formatting, permissions, saved file and metadata before claiming success. No direct document, metadata, approval, reminder or gate action is configured by this note. Never claim an action occurred unless the verified runtime reports success.
