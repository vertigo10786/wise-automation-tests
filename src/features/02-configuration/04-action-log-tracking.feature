Feature: Verify Action log tracking feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account

    Scenario: 1.78 Validate Super Admin reset password
        When I click on Account item on right menu
        And I click on Password Management button
        Then I will be navigated to the page with url contains 'account-settings'
        When I input on Reset Password form with following field
            | emailAddress  | password | repeatPassword | currentPassword |
            | change@me.com | changeme | changeme       | changeme        |
        And I click on Save button on reset password form
        Then I will be navigated to the page with url contains '/'
        And I login by super admin account
        Then I will be navigated to the page with url contains '/companies'

    Scenario: 1.79 Verify list of log categories is visible
        Then I should see the Logs Item is visible on left menubar
        When I click on the logs item
        Then The list of log categories are displayed

    Scenario:1.80 Verify user can access user logs
        When I click on the logs item
        And I click on User Button
        Then I will be navigated to the page with url contains 'category=USERS'

    Scenario: 1.81 Verify user can access groups logs
        When I click on the logs item
        And I click on Group Log Button
        Then I will be navigated to the page with url contains 'category=GROUPS'

    Scenario: 1.82 Verify user can access setting logs
        When I click on the logs item
        And I click on Setings Log Button
        Then I will be navigated to the page with url contains 'category=SETTINGS'

    Scenario: 1.83 Verify user can access events logs
        When I click on the logs item
        And I click on event Log Button
        Then I will be navigated to the page with url contains 'category=EVENTS'

    Scenario: 1.84 Verify user can access import data logs
        When I click on the logs item
        And I click on Import Log Button
        Then I will be navigated to the page with url contains 'category=IMPORT'

    Scenario: 1.86 Verify the user can export the logs to excel file
        When I click on the logs item
        And I click on User Button
        And I click on Export View button
        Then I should see downloaded file with name "users_action_logs.xlsx" is downloaded

        When I click on the logs item
        And I click on Group Log Button
        And I click on Export View button
        Then I should see downloaded file with name "groups_action_logs.xlsx" is downloaded

        When I click on the logs item
        And I click on event Log Button
        And I click on Export View button
        Then I should see downloaded file with name "events_action_logs.xlsx" is downloaded

        When I click on the logs item
        And I click on Import Log Button
        And I click on Export View button
        Then I should see downloaded file with name "import_action_logs.xlsx" is downloaded

        When I click on the logs item
        And I click on Setings Log Button
        And I click on Export View button
        Then I should see downloaded file with name "settings_action_logs.xlsx" is downloaded

    Scenario: 2.78 Validate display list of log categories on company
        When I click on the open button where company name 'LeoTran'
        And I click on the company logs item
        Then The list of log categories are displayed

    Scenario: 2.79 Verify user can access company user logs
        When I click on the open button where company name 'LeoTran'
        And I click on the company logs item
        And I click on User Button
        Then I will be navigated to the page with url contains 'category=USERS'

    Scenario: 2.80 Verify user can access company groups logs
        When I click on the open button where company name 'LeoTran'
        And I click on the company logs item
        And I click on Group Log Button
        Then I will be navigated to the page with url contains 'category=GROUPS'

    Scenario: 2.81 Verify user can access company setting logs
        When I click on the open button where company name 'LeoTran'
        And I click on the company logs item
        And I click on Setings Log Button
        Then I will be navigated to the page with url contains 'category=SETTINGS'

    Scenario: 2.82 Verify user can access company events logs
        When I click on the open button where company name 'LeoTran'
        And I click on the company logs item
        And I click on event Log Button
        Then I will be navigated to the page with url contains 'category=EVENTS'

    Scenario: 2.83 Verify user can access company import data logs
        When I click on the open button where company name 'LeoTran'
        And I click on the company logs item
        And I click on Import Log Button
        Then I will be navigated to the page with url contains 'category=IMPORT'
