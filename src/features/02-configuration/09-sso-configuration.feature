Feature: Validate user can able to config SSO Configuration
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 2.58 Validate config SSO Configuration with Microsoft
        When I click on Configarution button on the right menu
        And I click on sso Configuration item on left menu sidebar
        Then I will be navigated to the page with url contains 'company_sso/edit'
        When I select 'Microsoft' on Provider Dropdown
        And I input '213' on Company SSO ID input
        And I input on sso input with following field
            | clientID          | clientsecret          | urlCallback          |
            | MicrosoftcliendId | MicrosoftclientSecret | MicrosofturlCallBack |
        And I click on Update button on configuration page
        Then I should see 'Configuration updated' note is displayed
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I select 'Entreprise SSO' on authentification dropdown
        And I type '213' on Company SSO ID Input
        And I click on the login button
        Then I will be navigated to the page with url contains 'microsoftonline.com'

    Scenario: 2.59 Validate config SSO Configuration with Google
        When I click on Configarution button on the right menu
        And I click on sso Configuration item on left menu sidebar
        Then I will be navigated to the page with url contains 'company_sso/edit'
        When I select 'Google' on Provider Dropdown
        And I input on sso input with following field
            | clientID       | clientsecret       | urlCallback       |
            | GooglecliendId | GoogleclientSecret | GoogleurlCallBack |
        And I click on Update button on configuration page
        Then I should see 'Configuration updated' note is displayed
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I select 'Entreprise SSO' on authentification dropdown
        And I type '213' on Company SSO ID Input
        And I click on the login button
        Then I will be navigated to the page with url contains ''

    Scenario: 2.60 Validate config SSO Configuration with Facebook
        When I click on Configarution button on the right menu
        And I click on sso Configuration item on left menu sidebar
        Then I will be navigated to the page with url contains 'company_sso/edit'
        When I select 'Facebook' on Provider Dropdown
        And I input on sso input with following field
            | clientID         | clientsecret         | urlCallback         |
            | FacebookcliendId | FacebookclientSecret | FacebookurlCallBack |
        And I click on Update button on configuration page
        Then I should see 'Configuration updated' note is displayed

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I select 'Entreprise SSO' on authentification dropdown
        And I type '213' on Company SSO ID Input
        And I click on the login button
        Then I will be navigated to the page with url contains 'facebook.com'

    Scenario: 2.61 Validate config SSO Configuration with SAML
        When I click on Configarution button on the right menu
        And I click on sso Configuration item on left menu sidebar
        Then I will be navigated to the page with url contains 'company_sso/edit'
        When I select 'SAML' on Provider Dropdown
        And I input on sso input with following field
            | clientID     | clientsecret     | urlCallback     |
            | SAMLcliendId | SAMLclientSecret | SAMLurlCallBack |
        And I click on Update button on configuration page
        Then I should see 'Configuration updated' note is displayed
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I select 'Entreprise SSO' on authentification dropdown
        And I type '213' on Company SSO ID Input
        And I click on the login button
        Then I will be navigated to the page with url contains 'okta.com'