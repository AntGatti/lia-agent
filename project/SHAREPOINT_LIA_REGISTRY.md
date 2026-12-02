# LIA assessment library and metadata: proposed design

This is a **design proposal**, not a description of a configured SharePoint site.
The [technical flow](./lia-technical-process.svg) shows the process. It supersedes
the earlier proposal for a separate SharePoint list: the assessment document and
its library columns are the registry. Confirm the design, permissions, licensing
and direct agent capabilities with the privacy and Microsoft 365 administrators
before implementation.

## Site and libraries

- **Site:** [LIAAgent](https://ferrero.sharepoint.com/teams/LUX-LEG-LIAAgent/).
- **Existing supporting documents:** the screenshot shows a folder named
  `LIA Supporting Documents` in the Documents library, containing guidance and
  the original Word template. Keep these reference files separate from completed
  assessments. Verify the actual location and permissions in the tenant.
- **Proposed assessment document library:** `LIA Assessments`. Each assessment
  revision is one `.docx` file, with metadata on that file. Library views provide
  the registry; the file's built-in link opens the assessment. No separate
  registry list or duplicate document-link column is required.
- Enable version history and agree retention, access and audit policies. A library
  view is not a security boundary: configure actual SharePoint permissions.

## Assessment metadata

Requiredness below is a **process validation rule**, not necessarily a SharePoint
required-column setting. A file may be created before all properties can be written;
making every column mandatory at upload can block creation. Populate available
fields at creation and enforce the relevant gate before review or confirmation.
Dates are date-only; people must resolve to tenant identities.

| Column | Type | When required | Meaning and population |
|---|---|---|---|
| Assessment ID | Single line of text | Before draft is available | Stable unique ID across revisions, e.g. `LIA-<GUID>`; confirm a collision-safe allocation method rather than counting files. |
| Revision ID | Single line of text | Before draft is available | Unique revision identifier, e.g. GUID; prevents duplicate processing and ties review to one revision. |
| Revision number | Number | Before draft is available | Human-readable revision number; allocate safely per assessment. |
| Title | Single line of text | Before review | Name of the processing activity. |
| Region | Choice, multiple values | Before review | Countries or scope; initial choices EU, UK, Italy, Belgium, Germany, France, Spain, Global, EMEA and Other. Explain `Other` in the document. Confirm whether overlapping choices are appropriate. |
| Department | Single line of text | Before review | Department responsible for processing. |
| Owner | Person | Before review | Privacy Coordinator responsible for the assessment and future review. |
| Review status | Choice | Before draft is available | `Draft`, `Ready for review`, `Changes requested`, `Confirmed`, `Superseded`, or `Archived`; definitions below. Only an authorized reviewer may confirm. |
| Reviewer | Person | Before confirmation | Privacy Counsel or other authorized reviewer assigned to review. |
| Assessment date | Date | Before review | Date the draft assessment is completed and submitted for review, not its start date. |
| Confirmation date | Date | On confirmation | Date an authorized reviewer confirmed the exact revision. |
| Next review due | Date | On confirmation | Mandatory maximum: assessment date + **365 days**. An earlier review date may be set; extending the deadline requires a newly reviewed and confirmed revision, not a metadata edit. |
| LI outcome | Choice | On confirmation | `Yes`, `No`, or `Undetermined` while drafting. A confirmed `No` is a reviewed negative conclusion, not permission to process. |
| DPIA screening | Choice | Before confirmation | `Not assessed`, `Required`, or `Not required`; capture evidence and owner in the assessment, with a link to the DPIA if applicable. Escalate uncertainty. |
| RoPA reference | Single line of text or hyperlink | If applicable | Reference to the processing record, if available; flag missing information for the reviewer. |
| Review notes | Multiple lines of text | On changes requested | Reviewer feedback and remaining actions; do not use for sensitive content unnecessarily. |
| Confirmed version | Single line of text | On confirmation | SharePoint version or another verified reference to the exact reviewed revision, recorded by an authorized reviewer. |
| Approval record reference | Single line of text or hyperlink | On confirmation | Reference to the durable approval record: reviewer, decision, time and confirmed version. |

Use the built-in **Name**, **Modified**, **Modified By**, file link and SharePoint
version history instead of duplicating them. The file's approval record is for a
specific immutable revision; metadata-only edits must not be used to imply that
new document content was approved.

### Status and lifecycle

1. **Draft:** generated or being amended; not yet submitted. Missing facts or
   answers are marked `Unknown` / `Needs review`, never invented.
2. **Ready for review:** the coordinator confirms the intake, mandatory fields and
   all template prompts have a response or explicit uncertainty; a reviewer is
   assigned. This is not approval.
3. **Changes requested:** the reviewer returns the draft with notes. The
   coordinator revises it and resubmits; approval of a prior version does not
   carry forward.
4. **Confirmed:** an authorized human explicitly confirms a specific, unchanged
   revision, whether the LI outcome is `Yes` or `No`. `Undetermined` cannot be
   confirmed. A confirmed `Yes` still depends on the conditions and safeguards
   documented in the assessment; confirmation alone does not establish coverage
   for a different scope.
5. **Superseded:** a confirmed revision has been replaced by a newly confirmed
   revision. **Archived:** no longer in use, retained under policy.

For a review, create a **new document revision** with the same Assessment ID and
a new Revision ID. The prior confirmed revision remains the latest confirmed
record until the new one is confirmed, but is no longer **current** once overdue;
only mark the old one Superseded after the new revision is confirmed.
Compare and update both records safely; if the transition fails, flag it for
repair rather than present two conflicting current records. Whether an old
assessment remains suitable for processing during review is a legal decision,
not an automatic assurance.

### Mandatory annual review

- On each human confirmation, set `Next review due` to the assessment date plus
  365 days, or an earlier date required by the reviewer. This uses a maximum of
  365 days rather than a calendar year, including in leap years. A confirmation
  whose due date has already passed cannot be presented as current.
- The due date is inclusive: an assessment becomes **overdue on the following
  day**, using the agreed SharePoint site time zone. Missing or invalid due dates
  are treated as not current and flagged for repair. Confirm the site time zone
  before implementation.
- Annual review and escalation are mandatory. The target is reminders to the
  owner and reviewer 30 and 7 days before the deadline, on the due date and
  weekly when overdue. Whether native SharePoint rules or another approved
  non-Power-Automate capability can do this reliably must be verified; no
  scheduler is assumed to exist. Until verified, the privacy team must use
  the due and overdue views and maintain a manual reminder / escalation process.
- **Overdue is distinct from historical confirmation.** Retain `Confirmed` as
  the reviewer decision, but show an `Overdue — review required` effective state.
  The current-assessment check must compare the stored date with today's date
  each time; it must not rely solely on a reminder changing a status field.
  A due or overdue item remains in the review queue even if a revision is
  already being drafted.
- In the proposed solution, the deterministic coverage check must refuse to
  present an overdue, missing-date or otherwise unconfirmed assessment as
  current coverage. A confirmed `No` remains a negative outcome. A new review
  requires a fresh human confirmation before a new deadline can be set; do not
  auto-renew or merely edit the date. Earlier review is also required when
  relevant processing, guidance or circumstances change.
- A SharePoint view, reminder, or agent instruction alone cannot enforce this
  gate. Connect any agent answer or downstream process claiming current coverage
  to the deterministic date check; validate this integration and the required
  permissions in the proof of concept. If a consumer cannot be gated, show the
  overdue warning and treat enforcement there as **not implemented**. This
  design cannot by itself stop processing in external business systems; those
  systems require their own integrated gate and Privacy Counsel decides the
  appropriate action for an overdue assessment.

Reviewers must see the exact revision they approve. Record and verify the
SharePoint version when submitting and confirming; if content changed, require
resubmission. Prevent content edits between the final check and confirmation with
an enforced lock or equivalent version control; prove this in the proof of
concept. Lock down confirmed files and approval fields using enforced permissions
and an authorized human review process,
not a view or agent instruction. SharePoint library edit permissions do not by
themselves guarantee column-level protection: validate per-item permission
changes, service identity, approval audit and administrator exceptions in a
proof of concept. If those controls cannot be enforced, do not claim confirmation
is tamper-proof; require a controlled approval repository or another approved
design. Use an audit log and monitor privileged edits.

### Suggested views

| View | Filter | Useful columns |
|---|---|---|
| Needs human review | `Ready for review` | Title, region, owner, reviewer, assessment date, revision |
| Changes requested | `Changes requested` | Title, owner, reviewer, review notes, modified |
| Confirmed current | `Confirmed` and next review due on or after today | Title, region, LI outcome, owner, confirmation date, next review due |
| Drafts | `Draft` | Title, owner, modified, DPIA screening |
| Reviews due | `Confirmed` and next review due within 30 days, including overdue | Title, owner, next review due, region |
| Overdue / invalid date | `Confirmed` and due date before today or missing | Title, owner, reviewer, next review due |
| By region / history | Group or filter by region and Assessment ID | Status, revision, outcome, dates |

A `Confirmed` / `No` record is visible for audit but should not be reported as
coverage. When searching for coverage, check the exact activity, scope, region,
outcome, current status, actual due date and any review conditions; lack of a
search result does not prove lack of an assessment. Library view filters are
convenience only and must be tested for date and time-zone behavior.

## Proposed end-to-end technical process

1. The coordinator opens the specialized SharePoint-grounded agent and requests
   an assessment or review. The agent searches accessible guidance and existing
   assessments; the user verifies any apparent match. The screenshot confirms
   supporting files exist in a folder; it does not establish that the agent,
   assessment library or integrations are configured.
2. The agent guides the coordinator through the plain-language interview below,
   reuses confirmed answers, asks targeted follow-ups for gaps and distinguishes
   user facts from source-grounded suggestions. It presents a question-by-question
   recap and flags uncertainty. Avoid unnecessary personal data.
3. The coordinator reviews the answers and proposed metadata, corrects omissions,
   and explicitly confirms the request to create a draft. The agent checks each
   template prompt has an answer or explicitly marked uncertainty.
4. **Target, subject to tenant verification:** the SharePoint agent copies the
   original DOCX, fills its existing answer areas without changing the original,
   saves the completed draft directly to `LIA Assessments` and writes the library
   metadata. It must preserve every question and existing document structure.
   No separate handoff file or Power Automate is part of the desired process.
5. Verify the saved document and its library properties before reporting success.
   If any direct action is unavailable or fails, say exactly what was not done.
   Provide the reviewed answers and metadata for a coordinator to copy into the
   original template and save in SharePoint manually; do not imply that this
   fallback has created or updated a file.
6. The coordinator checks the DOCX and submits the actual revision to Privacy
   Counsel. The authorized reviewer requests changes or confirms the exact
   unchanged revision and records the decision. A change requires another review.
7. Views expose pending, current and overdue assessments. Annual review remains
   mandatory, but a working date gate and reliable reminders without Power
   Automate are **not yet verified**. Until implemented, the privacy team must
   monitor reviews and escalate manually; no automatic enforcement is claimed.
   A person completes reassessment; automatic legal monitoring is not assumed.

### Smart, easy intake experience

The user should describe the activity in ordinary language, not fill 33 separate
legal fields. The agent asks **one short group at a time**,
shows examples or possible choices where useful, and offers `Not sure` and
`Not applicable` where appropriate. It uses answers already supplied instead of
asking them again. Suggestions from documents or guidance are clearly labeled
as suggestions with a source; the user must confirm organization-specific facts.
It must not infer facts, legal compliance or a final outcome from a template or
a generic example.

| Interview group | Example user-facing prompt | Template mapping |
|---|---|---|
| Activity and purpose | “What are you doing, where, and what problem are you trying to solve? Who benefits, and what happens if you don't do it?” | P01–P06 |
| Rules and ethics | “Are there relevant privacy rules, other laws, industry codes or ethical concerns? If unsure, we'll flag them for counsel.” | P07–P10 |
| Necessity and alternatives | “How does this help? Could you achieve the same result with less data or a less intrusive method?” | N01–N04 |
| People and data | “Whose data is involved? Could it include sensitive, private, criminal-offence or children's data?” | D01–D04 |
| Expectations | “What's your relationship with people, how was data collected or explained, and would they expect this use?” Ask targeted follow-ups about third-party notices, time, new technology and evidence. | E01–E09 |
| Impact and safeguards | “What could happen to people? How likely and serious is it? What controls, transparency or opt-out are possible?” | I01–I06 and OPT |
| Decision and sign-off | “Review the draft and unresolved issues”; a qualified reviewer determines the Yes / No decision and justification. Capture who completed it and the date. | LI, COMMENT, COMPLETED_BY, COMPLETED_DATE |

Before the balancing questions, guide the user to the DPIA screening checklist and
record whether screening is complete, required or uncertain. Escalate as necessary;
do not silently skip a DPIA or imply an LIA replaces it.

**Example conversation:**

1. User: “We want CCTV at an office entrance in Italy.”
2. Agent: “Is the purpose to protect people and the building? Who can view the
   footage, and how long is it kept? If you don't know, say so.”
3. User confirms the purpose and explains access but does not know retention.
4. Agent summarizes those facts, marks retention `Unknown`, and proposes an
   impact or safeguard **as a suggestion**, not as a statement that it exists.
   It asks only the unanswered follow-ups needed for the mapped questions.
5. Before submission, the user sees the draft answers grouped by template
   section, source references, unanswered questions and proposed metadata. They
   can correct any item. The reviewer sees the same uncertainties in the document.

Internally maintain a checklist for every question ID: `answered`, `unknown` or
`not applicable` with a reason, plus its source or user confirmation. A single
user answer may support multiple template questions, but each must receive its
own labeled answer or explicit uncertainty in the Word document. `Not applicable`
is not an automatic skip: explain why and allow the reviewer to challenge it.
An `Unknown` entry addresses the question by flagging the gap, but is not a
completed answer: never describe the assessment as fully answered until all
required gaps are resolved or the reviewer accepts a justified non-applicability.
Do not silently fill Yes / No choices or present the agent's conclusion as an
approval. The optional comments field may be explicitly left blank.

The preferred user experience is **chat → review recap → agent saves the draft**
directly. The exact direct file editing, creation and metadata actions must be
available, authorized and tested in the tenant before they can be promised. Do
not promise save/resume across sessions unless it is implemented and tested.

### Template mapping

The supplied
[original template](../lia-agent/knowledge/gdpr-guidance-legitimate-interests-sample-lia-template%20%281%29.docx)
has **zero Word content controls** and eight top-level tables. It contains grouped
question text followed by shared blank answer cells; it is not a form with one
editable field per question. The inspected file's SHA-256 is
`9043044239b717ea98193dddd188b018507060bc30a6a20beeb6b64846864287`;
pin and revalidate the approved copy rather than assuming a same-named file is
identical. Map all questions individually, then render labeled
answers into the corresponding shared cell:

| IDs | Template section | Questions / target in original template |
|---|---|---|
| P01–P10 | Purpose | 10 questions; table 2, row 2 answer cell. |
| N01–N04 | Necessity | 4 questions; table 4, row 2 answer cell. |
| D01–D04 | Nature of personal data | 4 questions; table 6, row 3 answer cell. |
| E01–E09 | Reasonable expectations | 9 questions; table 6, row 6 answer cell. |
| I01–I06 | Likely impact | 6 questions; table 6, row 9 answer cell. |
| OPT | Opt-out | Yes / No selection; table 6, row 10, second cell. |
| LI | Can legitimate interests be relied upon? | Yes / No selection; table 8, row 1, second cell; provisional until human confirmation. |
| COMMENT | Justification | Optional comments; table 8, row 2. |
| COMPLETED_BY, COMPLETED_DATE | Sign-off fields | Table 8, rows 3 and 4, second cell; do not present completion as legal approval. |

IDs follow question order in the template. The 33 narrative questions, two Yes / No
decisions, optional justification and two completion fields must each be
accounted for. Yes / No fields may remain explicitly undetermined in a draft;
they require an actual human-reviewed choice before confirmation. Include DPIA
screening before the balancing test, and follow up on privacy notices and other
required actions. The template's DPIA instruction and the guide's discussion
should be interpreted by Privacy Counsel; do not automatically treat a DPIA as
replacing or authorizing an LIA.

Microsoft documents that Copilot in SharePoint can create Word files, but that
does not establish that this particular agent can populate this exact DOCX,
preserve its formatting and update its metadata. Test the actual experience;
the original has no content controls and must remain unchanged.

SharePoint's native autofill columns may help extract some descriptive metadata,
subject to tenant availability and testing. Microsoft currently documents English
file processing only and does not support Person columns in this feature, so it
cannot be assumed to populate the Owner or Reviewer. Do not use AI-extracted
metadata as a substitute for an authorized human confirmation or a review gate.

## Proof-of-concept acceptance checks

- Compare the generated DOCX with the exact original in Word: all questions,
  headings, instructions, answer locations and layout remain intact; all mapped
  questions and completion fields are accounted for.
- Exercise unknown answers, no opt-out, both LI outcomes, required DPIA and
  returned-for-changes; nothing unreviewed becomes confirmed.
- Walk a non-expert through a realistic assessment: a few grouped responses
  must map to every applicable question, suggestions require confirmation,
  unknown / not-applicable answers remain explicit, and the recap can be
  corrected before submission. Test direct creation and any save/resume
  behavior with the intended user permissions.
- Verify that only authorized reviewers can confirm, confirmation refers to the
  exact reviewed version, editing invalidates pending approval and confirmed files
  cannot be silently changed by ordinary users.
- Verify duplicate requests, failures between file creation and metadata update,
  concurrent review, stale approval, notification failure and safe recovery.
- Verify annual reminders and escalation, due-day and first-overdue boundaries,
  missing dates, site time zone, leap years, missed reminders, early review
  and that only a newly confirmed review restores current status. Verify every
  supported coverage consumer checks the actual due date rather than relying
  solely on a reminder, view or stale status.
- Verify permissions, audit/retention, accessibility, tenant licensing, agent
  knowledge scope and direct file / metadata actions before promising the desired
  experience; test the manual Word fallback.

## References

- [Microsoft: SharePoint agent experience and upgrade paths](https://learn.microsoft.com/en-us/sharepoint/upgrade-sharepoint-agents)
- [Microsoft: Copilot in SharePoint capabilities](https://learn.microsoft.com/en-us/sharepoint/copilot-in-sharepoint-get-started)
- [Microsoft: SharePoint autofill columns and limitations](https://learn.microsoft.com/en-us/sharepoint/copilot-in-sharepoint-create-autofill-columns)
- [Microsoft: configure library versioning and content approval](https://support.microsoft.com/en-us/sharepoint/lists/documents-and-library/enable-and-configure-versioning-for-a-list-or-library)
- [LIA agent requirements](./LIA_AGENT_REQUIREMENTS.md) and
  [meeting transcription](./meeting-transcription.md).
