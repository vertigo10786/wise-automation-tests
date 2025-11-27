Feature: validate Budget feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on Open button where event name "Eventwise Event" on event list

    Scenario: A10.1, A10.2, A10.3, A10.4 - Verify the user can set budget for per event when accessing the budget section on the event
        When I click on budget button on left menu sidebar
        And I input '50' on Budget input
        And I input '60' on Actual input
        And I click on Update button on budget page
        Then 'The initial budget field must be greater than or equal to 60' the warning message is displayed
        When I input '40' on Actual input
        And I click on Update button on budget page
        Then The Balance should have value '10'
        And the actual budget per guest is calculated by dividing the actual amount by the number of accepted guests


