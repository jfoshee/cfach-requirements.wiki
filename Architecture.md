
## Behavioral Acceptance Test Architecture

The tests should be written in Gherkin.

There should be two types of Behavioral tests: UI and API.

The Step Definitions should only depend on protocol Drivers written in .NET.
There should be a UI Driver and an API Driver.

The Step Definitions must have no direct implementation knowledge.

### UI Driver

The UI Driver can use Selenium and can make some general assumptions about the UI.
