A [[Social Worker]] (SW) attends a clinic visit with the [[Patient]].

The visit could be pre or post surgery.

The visit usually includes an exam with a physician. (What type of physician?)

The Social Worker captures important information from the visit.

The Social Worker may also act as an interpreter in the exam room.

## Information Captured

During the visit the SW captures the following:

- SW writes notes in a diary
- SW notes the date of the next clinical appointment
- SW takes prescription information
- SW notes the date the prescription needs to be refilled
- SW takes requests / orders for other labs or exams (e.g. chest x-ray)
- SW takes [[Echocardiogram]] report or recording
  - Could be hard copy paper report or digital
  - Printed report includes interpretation (from whom?)
  - Digital copy is preferable and includes “moving echo” (What is the file format?)
  - Digital copy is copied onto a USB flash drive
    - The patient or SW must provide the drive?

## Recording the Visit

When the SW returns to the office, the above information is recorded in the System.

We propose this process for entering the visit information:

1. SW inputs the Patient ID
    - If the patient does not yet have an ID there is an option to create a new Patient ID.
    - The Patient ID should be easy for a human to transcribe without errors
      - It should be an alphanumeric string of a fixed length (e.g., 8 characters)
      - The back-end should be case-insensitive with respect to the ID in requests
        - But, the server should be consistent in always using the same case
      - It should exclude confusing characters like 'O', '0', 'I', '1', 'l'.
      - It should start with the patient's initials so it is easy to detect errors.
      - It should have a separator between initials and a few random characters like `-` (e.g. jfk-4b2h).
      - The back-end should tolerate other separators used in the ID in requests (e.g. underscore `jfk_4b2h`)
        - But, the server should be consistent in always using the same separator
2. SW is assisted in creating a new record to update the financial ledger (budget) for the Patient.
3. SW is assisted in creating a new record for the Patient’s prescription refill date.
4. SW is assisted in creating a new record for the Patient’s next clinical visit date.

In conjunction with steps 3 and 4 the System creates reminders for the SW for the dates. The reminders are set for 2 days prior to the event date.

The reminders help the SW to line up funds transfers and travel assistance in advance so that the event is not missed.

The reminders should be “shareable” or “transferable” to another colleague so that in the event that the SW is unavailable, a colleague may take care of them.

## Proposed Design

We propose to continue using Google Sheets as the system of record for the above records. Each table is in a different Sheet as described in [[Current System]].

We will insert a column for `Patient ID` beside the Patient's Name.

We propose to use Google Calendar for the reminders.
Google Calendar makes it possible to forward calendar events, so sharing is not something we need to implement.

### Patient ID

- Use hyphen `-` for the separator.
- Use 3 characters for the random suffix.
- Use upper-case for the server.
- Tolerate other separators from client: `[ '_', '=', '/', '\', '|', '~' ]`
  - As well as other common Unicode dashes (e.g. em dash) that can be created in word processors.

### Proposed UX

We propose a user experience like the following:

- The first dialog:
  - Text box labeled "Patient ID"
  - A Default button labeled "Record Visit"
  - Button labeled "New Patient"
    - Prompts for Patient Name
    - The System creates a new Patient ID
- The second dialog (replaces the first after pushing either button)
  - Label with Patient ID at the top
  - Label with the Patient Name
  - A text box labeled "Visit Date"
  - A text box labeled "Procedure"
  - A text box labeled "Cost"
  - A text box labeled "Drug Refill Date"
  - A text box labeled "Next Appointment Date"
  - A "Submit" button

### Data Model

- Each Patient should have a budget or "Approved Funds"
  - TODO: Does it reset each year?
  - "Running balance" will be calculated
- There can be multiple Clinical Visits per Patient
- There can be multiple Procedures per Clinical Visit
- Each Procedure has a Cost
- TODO: Is there a comment per Procedure or per Clinical Visit?

### Google Sheets Storage

#### Scenario: Patient exists in spreadsheet with ID, next row blank

    Given a Patient exists in database with name "Ex Pat" and ID "EP-1234"
    And in the Budget Google Sheet on Row 10 is Patient Name "Ex Pat"
    And in the Budget Google Sheet on Row 10 is Patient ID "EP-1234"
    And in the Budget Google Sheet Row 11 is blank
    And the Social Worker is on the record visit form for patient with ID "EP-1234"
    When the Social Worker inputs the visit date "2024-07-16"
    And the Social Worker inputs the procedure "Echo"
    And the Social Worker inputs the cost "5000"
    And the Social Worker clicks "Submit"
    Then in the Budget Google Sheet on Row 11 is Procedure "Echo"
    And in the Budget Google Sheet on Row 11 is Cost "5000"

#### Scenario: Patient exists in spreadsheet with ID, next row populated

    Given a Patient exists in database with name "Ex Pat" and ID "EP-1234"
    And in the Budget Google Sheet on Row 10 is Patient Name "Ex Pat"
    And in the Budget Google Sheet on Row 10 is Patient ID "EP-1234"
    And in the Budget Google Sheet on Row 11 is Procedure "Consultation"
    And in the Budget Google Sheet on Row 11 is Cost "2000"
    And the Social Worker is on the record visit form for patient with ID "EP-1234"
    When the Social Worker inputs the visit date "2024-07-16"
    And the Social Worker inputs the procedure "Echo"
    And the Social Worker inputs the cost "6000"
    And the Social Worker clicks "Submit"
    Then in the Budget Google Sheet on Row 12 is Procedure "Echo"
    And in the Budget Google Sheet on Row 12 is Cost "6000"

#### Scenario: Patient does not exist in spreadsheet

    Given a Patient exists in database with name "New Pat" and ID "NP-4321"
    And the Social Worker is on the record visit form for patient with ID "NP-4321"
    And in the Budget Google Sheet on Row 20 is Patient Name "Ex Pat" and Patient ID "EP-1234"
    And in the Budget Google Sheet Row 21 is blank
    And in the Budget Google Sheet Row 22 is blank
    And in the Budget Google Sheet Row 23 is blank
    And in the Budget Google Sheet there 23 rows of data
    When the Social Worker inputs the visit date "2024-07-16"
    And the Social Worker inputs the procedure "Consultation"
    And the Social Worker inputs the cost "2000"
    And the Social Worker clicks "Submit"
    Then the Budget Google Sheet has 24 rows
    And in the Budget Google Sheet on Row 24 is Patient Name "New Pat" and Patient ID "NP-4321"
    And in the Budget Google Sheet on Row 24 is Procedure "Consultation"
    And in the Budget Google Sheet on Row 24 is Cost "2000"
