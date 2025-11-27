Feature: Validate Event Dashboard
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 5.6, 5.7, 5.8, 5.9, 5.10 - Validate Event Dashboard
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        Then I will be navigated to the page with url contains 'event'
        And I should see the dashboard displayed with Event information, Statistics field, Scheduled emails field, Webex Event field