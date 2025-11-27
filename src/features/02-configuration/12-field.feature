Feature: 2.1 Validate Field Featur
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 2.1 Validate Admin User Company can to able upload excel file
        When I click on Configarution button on the right menu
        And I click on field button on left menu sidebar
        Then I will be navigated to the page with url contains 'field'
        And the 'firstname' input, 'lastname' input, 'email' input should be disabled
        When I click Add Button on field page
        And I click on Save Button
        Then I should see 'Fields saved!' note is displayed
