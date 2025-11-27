Feature: Validate Admin User Company can login, access company, change password, access FAQ page, log out
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account

    Scenario: 1.21 Validate add Admin user
        When I click on the open button where company name 'LeoTran'
        Then I will be navigated to the page with url contains 'users'
        When I click on Users button on left menu sidebar
        And I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name                    | emailAddress                   |
            | Cypress Automation Test | adminCompany@cypress.eventwise |
        And I check on Admin checkbox
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Cypress Automation Test' and email 'adminCompany@cypress.eventwise' is displayed

    Scenario: Validate Admin User Company can to able login, access company
        #1.49 Validate Log out
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        #1.52 Validate user has access to his company only
        When I login with a property admin account 'adminCompany@cypress.eventwise'
        Then I can able to access to my company

    Scenario: Validate Admin User Company can to change password, lout out
        #1.58, 1.59, 1.60
        And I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        When I click on Account item on right menu
        And I click on Password Management button
        Then I will be navigated to the page with url contains 'account-settings'
        When I input on Reset Password form with following field
            | emailAddress                   | password        | repeatPassword  | currentPassword |
            | adminCompany@cypress.eventwise | EventWise@2024! | EventWise@2024! | EventWise@2024! |
        And I click on Save button on reset password form
        Then I will be navigated to the page with url contains '/'
        When I login with with a property admin account 'adminCompany@cypress.eventwise' with new password
        Then I can able to access to my company

    Scenario: 1.54, 1.55, 1.56, 157 - Validate User able to select language
        When I click on language button and choose 'it' option
        Then the Language Dropdown should have value 'it'
        When I click on language button and choose 'fr' option
        Then the Language Dropdown should have value 'fr'
        When I click on language button and choose 'de' option
        Then the Language Dropdown should have value 'de'
        When I click on language button and choose 'en' option
        Then the Language Dropdown should have value 'en'

    Scenario: 1.62 - Verify enable 2FA in company detail
        When I click on the edit button where company name 'LeoTran'
        And I click on "Yes" Input on Two-factor authentication field
        And I click on Update Button on Edit Company Page
        Then I will be navigated to the page with url contains 'companies'
        When I click on Account item on right menu
        And I click on the Log out button
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        When I click on Account item on right menu
        And I click on Password Management button
        Then I will be navigated to the page with url contains 'account-settings'
        And The Two factor authentication is visibile

    Scenario: 1.63 - Verify disable 2FA in company detail
        When I click on the edit button where company name 'LeoTran'
        And I click on "No" Input on Two-factor authentication field
        And I click on Update Button on Edit Company Page
        Then I will be navigated to the page with url contains 'companies'
        When I click on Account item on right menu
        And I click on the Log out button
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        When I click on Account item on right menu
        And I click on Password Management button
        Then I will be navigated to the page with url contains 'account-settings'
        And The Two factor authentication is hidden

    Scenario: 1.64 1.65 - Verify User enable/disable 2FA feature on Configuration page
        When I click on Account item on right menu
        And I click on the Log out button
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on Configarution button on the right menu
        And I click on 2FA Configarution item
        And I click on "Yes" Input on Two-factor authentication field
        And I click on Update button on configuration page
        When I click on Account item on right menu
        And I click on Password Management button
        Then I will be navigated to the page with url contains 'account-settings'
        And The Two factor authentication is visibile
        When I click on Eventwise Logo
        And I click on Configarution button on the right menu
        And I click on 2FA Configarution item
        And I click on "No" Input on Two-factor authentication field
        And I click on Update button on configuration page

        When I click on Account item on right menu
        And I click on Password Management button
        Then I will be navigated to the page with url contains 'account-settings'
        And The Two factor authentication is hidden