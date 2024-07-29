
The current systems of record are Google Sheets spreadsheet and a Trello board.

## Trello Board

The Trello Board has a card per [[Patient]]. It is used to store files such as the [[echocardiogram]].

## Google Sheets

The Google Sheet stores records on clinical appointments, financial budget and transactions,
and prescriptions.

The 2024 Medical Activities sheet is found at:
<https://docs.google.com/spreadsheets/d/12_AoshgSHWdbHinyWeSpQBq_WNAhek_-ey79690ifmw/>

The Sheets are:

- `"MEDICAL BUDGET 2024 _CLINICS"`
- `"ONGOING APPOINTMENT 2024"`
- `"ONGOING APPOINTMENT 2025"`
- `"CALENDER  OF EVENTS 2024"`
- `"DISPENSING SHEET 2024"`

The total number of records in each sheet is in low hundreds, so could be read into memory.

### MEDICAL BUDGET 2024 _CLINICS

Headers in Row 3 starting in Column C:

- `"Date"`
  - May contain:
    - Month name section heading
    - "Opening Balance"
    - Date in format `"dd/MM/yyyy"`
      - Sometimes dots used instead of slashes e.g. `"09.07.2024"` (for July 9th)
    - Malformed dates like `"7/2./2024"` (for February 7th)
    - Blank
- `"Patients Name"`
  - Contains a patient's name in simple format `<First> <Last>` or `<First> <Middle> <Last>`
  - Blank values which imply repetition; the record is for the patient named above
- `"Approved Funds"`
  - The total amount of money budgeted for the Patient
  - 1 value per Patient
  - On the same row as the populated Patient name
- `"Procedure"`
  - A short name for the type of clinical visit
  - Usually one of: `[ "Echo", "Consultation", "ECG", "Wound dressing", "Blood work", "clinic" ]`
  - May be misspelled e.g. "Consoltation"
  - Other unique values: `[ "Consultation/Urologist", "Regestration form KNH" ]`
- `"Cost"`
  - The cost of a Procedure
  - The Procedure always has a name populated when Cost is present
  - But, sometimes the Cost is blank for a Procedure
- `"Running balance"`
  - The balance of funds available for the Patient after the Procedure on that row, or preceding row
  - For example `0` might be on an otherwise blank row after the Patient's last Procedure
  - Usually only one value is present per Patient
  - The value could also be on the first row for that Patient
  - Can be negative (i.e. when the Patient uses more funds than budgeted)
  - Most Patient's start with a Budget of `12000`. A few are `15000`
- `"S.W COMMENTS"`
  - Comments of the [[Social Worker]]
  - Usually explains whether or why a Patient has gone over budget

Most Patient's have blank rows that could be used for new records.
