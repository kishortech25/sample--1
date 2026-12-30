# 02 — Requirements and Scope

## Target Users
- **Shelter Staff**: Record animal intakes, medical logs, care reminders, adoption listings, and adoption workflows.
- **Volunteers**: View assigned shifts, check availability, confirm attendance, and request substitutions.
- **Managers**: Oversee shelter dashboards, approve public adoption listings, reconcile donations, review analytics, and generate printable funder reports.

## Core Workflows & Acceptance Criteria
1. **Animal Intake**
   - Record unique shelter ID, name, species, estimated age, arrival date, source, condition notes, and assigned enclosure.
   - Prevent duplicate shelter IDs; require explicit validation on required fields.
   - Authorised staff can update care and adoption status.
2. **Medical Logs & Care Reminders**
   - Log veterinary visits, vaccinations, treatments, prescribed medication instructions, and follow-up dates with author and timestamp.
   - Support corrections while preserving edit history; never auto-generate diagnoses or dosages.
   - Schedule local reminders for follow-ups with rescheduling/completion and clear overdue vs. completed labels.
3. **Volunteer Shift Scheduling**
   - Store minimal necessary volunteer contact info, availability, and assigned duties.
   - Enforce overlap checks, shift capacity limits, substitutions, and attendance confirmation.
4. **Donation Tracking**
   - Record cash, bank, or in-kind donations with date, amount/quantity, currency, purpose, restricted fund flag, and optional/anonymous donor details.
   - Support corrections without processing real payments.
5. **Adoption Listings & Workflow**
   - Editable public listing previews with approved photos, species, temperament observations, care requirements, and availability.
   - Exclude confidential medical/donor/applicant records; require staff approval before publishing.
   - Track enquiries, applications, review, approval, and completed adoption with confirmation before changing animal status.
6. **Printable Funder Reports**
   - Generate PDF reports with shelter name, reporting period, aggregate activity, donation breakdown (monetary vs. in-kind), and charts.
   - Exclude private donor or medical details by default.
