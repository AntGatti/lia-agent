# LIA Agent Requirements

**Agent Name:** LIA (Legitimate Interest Assessment)  
**Purpose:** Automate the creation and management of Legitimate Interest Assessments (LIA) for GDPR compliance

## Overview
The LIA agent streamlines the process of conducting Legitimate Interest Assessments, which are legally required whenever an organization decides to process personal data based on legitimate interest as the lawful basis under GDPR. The agent guides privacy teams through a structured assessment process and generates comprehensive documentation.

## Core Use Cases

### 1. Create New LIA Assessment
- Initiate a new LIA for a data processing activity
- Guide users through data collection about the processing activity (e.g., CCTV surveillance)
- Apply system knowledge to identify if the activity is already covered by existing assessments

### 2. Review/Update Existing LIA
- Review and update existing LIA when regulations change or ecosystem factors shift
- Revise assessments based on new legal guidance or case law
- Handle scenario where existing template or policy governs the processing activity

### 3. Check for Coverage Gaps
- Analyze whether a processing activity is already covered by existing policies/procedures
- Create a list of common treatment activities that may be under legitimate interest basis
- Identify activities that fall outside current scope

### 4. Auto-Populate Registry
- Maintain a centralized register of all LIAs created
- Track metadata: activity name, country/region, assessment date, responsible party
- Enable periodic reviews (6 months, 1 year, etc.) based on registration data

## Key Features

### Assessment Workflow
1. **Input Collection** - User provides processing activity details (e.g., "CCTV security at building entrance")
2. **Knowledge Base Lookup** - Agent searches existing policies, procedures, and informative documents to find relevant information
3. **Question Response** - Agent guides user to answer 3 principal questions based on GDPR authority guidelines (e.g., ICO template):
   - Impact on individuals
   - Balancing test (organizational interest vs. individual interest)
   - Necessity test
4. **Answer Generation** - Agent generates structured answers based on:
   - User input
   - Public legal sources and case law
   - Regulatory guidance
5. **Document Generation** - Outputs PowerPoint document with:
   - Completed assessment answers
   - Conclusion and recommendations
   - Regional/country-specific considerations
   - Version control information

### Knowledge Base Components
- **Quick Reference Guide** - Legitimate Interests Assessment (LIA) Quick Guide (included in knowledge folder)
- **Policy Repository** - Organization's existing privacy policies and procedures
- **Legal References** - GDPR guidelines, authority guidance, case law databases
- **Template Library** - Populated and blank assessment templates
- **Organizational Data** - Company-specific legitimate interests, processing purposes

### Output & Storage
- Generated assessments saved to SharePoint
- Documents include revision tracking and approval workflow
- Registry entries track assessment history for compliance audits

## Technical Requirements

### Integration Points
- **SharePoint** - Document storage and registry management
- **Knowledge Sources** - Legal databases, authority guidance sites, organizational policies
- **Templates** - GDPR authority templates (e.g., ICO Legitimate Interest Assessment)

### Agent Capabilities
- Natural language processing of assessment questions
- Structured reasoning based on GDPR legal framework
- Retrieval of relevant case law and regulatory guidance
- Regional variation handling (country-specific legal interpretations)
- Markdown/PowerPoint document generation

### Multilingual Support
- Support for Italian (primary)
- Regional legal variations by country

## User Personas
1. **Privacy Coordinator** - Creates and manages assessments
2. **Privacy Counsel** - Reviews and validates assessments
3. **Regional Privacy Leads** - Adapts assessments for different jurisdictions

## Constraints & Assumptions
- Initial scope: Static LIA creation (not real-time dynamic updates based on news/regulations)
- Document generation initially through external tools (PowerPoint, SharePoint)
- Future enhancement: Dynamic regulation monitoring and automatic LIA updates
- System prompt-based reasoning required (not generative answers without structure)
- Use of approved GDPR and authority language standards

## Success Metrics
- Reduction in time to complete LIA assessment (from 6+ hours to ~20-30 minutes)
- Consistent assessment quality across regions and coordinators
- Complete coverage of organizational data processing activities
- Accurate tracking of assessment history for audits

## Future Enhancements
- Automated periodic review triggers based on assessment age
- Integration with external regulation monitoring services
- Real-time updates to assessments when new legal guidance is published
- Multi-agent coordination for cross-regional assessments
