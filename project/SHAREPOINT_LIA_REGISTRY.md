# SharePoint LIA Assessment Registry

## Overview

The LIA Assessment Registry is a simple SharePoint list that maintains a basic inventory of Legitimate Interest Assessments (LIAs) conducted within the organization.

### Purpose
- Track which data processing activities have been assessed
- Maintain approval status and reviewer information
- Schedule periodic reviews (every 12 months)
- Enable the LIA Agent to check coverage and retrieve assessment history

## SharePoint List Structure

### List Name
**LIA Assessment Registry**

### List Type
- Simple SharePoint List with standard columns
- Integrates with Copilot for SharePoint for queries

## Essential Fields (v1.0 - MVP)

| # | Field Name | Type | Required | Description |
|---|---|---|---|---|
| 1 | **Assessment ID** | Single line of text | Yes | Unique identifier (e.g., LIA-2026-001, LIA-2026-002) |
| 2 | **Title** | Single line of text | Yes | Processing activity name (e.g., "CCTV Security Monitoring") |
| 3 | **Region** | Choice | Yes | Geographic scope (EU, UK, Italy, Belgium, Germany, etc.) |
| 4 | **Department** | Single line of text | Yes | Responsible department (e.g., "Security", "HR", "IT") |
| 5 | **Status** | Choice | Yes | Workflow state: Draft / Approved / Active / Archived |
| 6 | **Assessment Date** | Date | Yes | Date assessment was completed |
| 7 | **Approval Date** | Date | No | Date Privacy Counsel approved |
| 8 | **Review Due Date** | Date | Yes | Automatic: Assessment Date + 12 months |
| 9 | **Document Link** | Hyperlink | Yes | Link to assessment document |
| 10 | **Owner** | Person | Yes | Privacy Coordinator responsible for this assessment |

## List Views (Simple)

### 1. **All Assessments** (Default)
- Columns: Assessment ID, Title, Region, Status, Review Due Date
- Sorted by: Review Due Date

### 2. **Reviews Due** (For tracking)
- Filter: Review Due Date ≤ 30 days from today
- Columns: Assessment ID, Title, Owner, Review Due Date

### 3. **By Region** (For reporting)
- Group by: Region
- Columns: Assessment ID, Title, Status, Approval Date

## Agent Integration

### Agent Query Capabilities
The agent will access this list to:

1. **Check Coverage**
   ```
   "Do we already have an assessment for CCTV?"
   ```
   - Returns existing assessment(s) with ID and status

2. **List Assessments by Region**
   ```
   "Show all LIAs for Italy"
   ```
   - Returns assessments filtered by region

3. **Find Reviews Needed**
   ```
   "Which assessments need review?"
   ```
   - Returns assessments with Review Due Date < today

### Agent Update Capabilities
When agent completes an assessment:

1. Create new registry entry with metadata
2. Link assessment document
3. Set status to "In Review"
4. Automatically calculate Review Due Date (Assessment Date + 365 days)

## Data Entry

### Who Can Edit?
- Privacy Coordinators (create/update entries)
- Privacy Counsel (update approval status)
- Administrator (manage list structure)

### Required Workflow
1. Create new entry with Assessment ID, Title, Region, Department, Owner
2. Assessment Date filled when assessment starts
3. Document Link added when assessment is completed
4. Status moves to "Approved" after Privacy Counsel reviews
5. Status moves to "Active" for live assessments
6. Review Due Date triggers annual review workflow

## Field Descriptions

### Assessment ID
Unique identifier in format: `LIA-YYYY-MM-###`
- YYYY = year assessment created
- MM = month
- ### = sequential number (001, 002, etc.)
- Example: LIA-2026-11-001

### Title
Descriptive name of the processing activity.
- Example: "CCTV Security Monitoring", "Email Archiving", "AI Performance Scoring"

### Region
Geographic scope where assessment applies.
- Options: EU | UK | Italy | Belgium | Germany | France | Spain | Global | EMEA | Other

### Department
Organization department or function responsible.
- Examples: Security, HR, IT, Marketing, Finance, Operations

### Status
Assessment lifecycle stage:
- **Draft** - Under development
- **Approved** - Privacy Counsel approved, ready for use
- **Active** - In use for ongoing processing
- **Archived** - No longer used, kept for history

### Assessment Date
Date when assessment was completed (when agent finished the assessment process).

### Approval Date
Date when Privacy Counsel approved the assessment (if required).

### Review Due Date
When next review is due. Auto-calculated as: Assessment Date + 365 days

### Document Link
Hyperlink to the completed assessment document (stored in SharePoint, Teams, or Drive).

### Owner
Privacy Coordinator or person responsible for maintaining this assessment.

## Simple Power Automate Workflow (Optional v1.1)

### Review Reminder - Trigger: Monthly (1st of month)
**When:** Monthly at 9:00 AM  
**Action:** Send email to Owner for any assessment with Review Due Date ≤ 30 days

### Auto-Calculate Review Date - Trigger: Item Created/Modified
**When:** Assessment Date is populated  
**Action:** Set Review Due Date = Assessment Date + 365 days

## Example Registry Entries

### Entry 1
- **Assessment ID:** LIA-2026-11-001
- **Title:** CCTV Security Monitoring
- **Region:** Italy
- **Department:** Security
- **Status:** Active
- **Assessment Date:** 2026-11-15
- **Approval Date:** 2026-11-20
- **Review Due Date:** 2027-11-15
- **Document Link:** [Link to assessment]
- **Owner:** John Smith

### Entry 2
- **Assessment ID:** LIA-2026-11-002
- **Title:** Email Archiving
- **Region:** EU (All)
- **Department:** IT
- **Status:** Approved
- **Assessment Date:** 2026-11-10
- **Approval Date:** 2026-11-18
- **Review Due Date:** 2027-11-10
- **Document Link:** [Link to assessment]
- **Owner:** Maria Garcia

## Future Enhancements (v2.0+)

When the list is mature, consider adding:
- Versioning (v1.0, v1.1, v2.0)
- Risk level (Low / Medium / High)
- Next action required
- Last reviewer comments
- Multiple data categories
- Regional variations per assessment
- Related policy/procedure links
- Audit tracking

