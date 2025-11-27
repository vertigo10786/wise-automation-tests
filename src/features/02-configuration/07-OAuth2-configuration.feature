Feature: Validate user can able to config OAuth2 Configuration
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'
    Scenario: 2.12, 2.13, 2.14 - Validate user can able to Add, Edit, Delete OAuth2 Configuration
        When I click on Configarution button on the right menu
        And I click on OAuth2 Configuration item on left menu sidebar
        And I click Add OAuth2 Client button
        And I input 'EW Auth' on Client Name input
        And I input 'http://ew@localhost.com' on Redirect url
        And I click on Create OAuth2 Client Button
        Then I should see 'OAuth2 Client was added!' note is displayed
        And I Should see a client name 'EW Auth' is displayed on OAuth2 Client table
        When I click on Edit button where client name 'EW Auth'
        And I input 'EW Auth Update' on Client Name input
        And I click on Update OAuth2 Client Button
        Then I should see 'OAuth2 Client was updated!' note is displayed
        And I Should see a client name 'EW Auth Update' is displayed on OAuth2 Client table
        When I click on delete button where client name 'EW Auth Update'
        And I click on the Confirm button on window popup
        Then I should see 'OAuth2 Client was revoked!' note is displayed
        And I should see client name 'EW Auth Update' not exist on OAuth2 Client table