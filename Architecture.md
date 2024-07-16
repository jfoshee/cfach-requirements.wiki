
## Behavioral Acceptance Test Architecture

The tests should be written in Gherkin.

There should be two types of Behavioral tests: UI and API.

The Step Definitions should only depend on protocol Drivers written in .NET, or on Stubs for 3rd party services.
There should be a UI Driver and an API Driver for our system.
There should be Stubs for 3rd party services such as Google Sheets and Google Calendar.

The Step Definitions must have no direct implementation knowledge.

### Scenarios

A good Behavior-Driven Development (BDD) scenario should be clear, concise, and focused on a specific aspect of the application's behavior. Here are key elements that make a good BDD scenario:

1. Clear Structure: Follow the Given-When-Then format to ensure consistency and readability:

    - Given: Describes the initial context or state of the system.
    - When: Describes the action or event that triggers the scenario.
    - Then: Describes the expected outcome or result of the action.

2. Understandable Language: Use simple and domain-specific language that can be easily understood by all stakeholders, including non-technical team members.

3. Single Responsibility: Focus on one behavior per scenario to keep it simple and prevent overlapping or conflating multiple behaviors.

4. Concrete Examples: Provide specific and concrete examples rather than abstract descriptions. This helps in understanding the exact behavior and aids in writing precise tests. It must be unambiguous what action is being taken or what is expected.

5. Relevance: Ensure that the scenario is relevant to the business requirements and adds value by covering an important aspect of the system's behavior.

6. Independence: Scenarios should be independent of each other. Each scenario should be able to run in isolation without depending on the state or result of another scenario.

7. Testable: Scenarios should be written in a way that they can be easily automated and tested. Avoid scenarios that are too broad or vague to be effectively tested.

8. Consistent Naming: Use consistent terminology and naming conventions throughout the scenarios to maintain clarity and avoid confusion.

The Scenarios should describe how the System should behave, not how the user should behave.

Each `Then` step should be responsible for verifying a single outcome so that step definitions are focused and reusable.

There can be multiple Scenarios per Feature.
A Feature should be 1 file (code block).

### UI Driver

The UI Driver can use Selenium and can make some general assumptions about the UI.
