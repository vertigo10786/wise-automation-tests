Feature: 2.2, 2.3, 2.4, 2.5: Validate user role feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: Validate user can able to Add admin company
        When I click on Configarution button on the right menu
        And I click on Users button on left menu sidebar
        And I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name   | emailAddress                  |
            | Reader | readeruser1@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Reader' and email 'readeruser1@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name      | emailAddress                      |
            | Controler | controlleruser1@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Controler' and email 'controlleruser1@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name   | emailAddress                  |
            | Member | memberuser1@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Member' and email 'memberuser1@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name    | emailAddress                   |
            | Manager | manageruser1@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Manager' and email 'manageruser1@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name   | emailAddress                  |
            | Member | memberuser2@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Member' and email 'memberuser2@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name   | emailAddress                  |
            | Member | memberuser3@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Member' and email 'memberuser3@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name    | emailAddress                      |
            | Advisor | advisor.test+01@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Advisor' and email 'advisor.test+01@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name    | emailAddress                      |
            | Advisor | advisor.test+02@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Advisor' and email 'advisor.test+01@cypress.eventwise' is displayed

        When I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name     | emailAddress                    |
            | Scanning | scanninguser1@cypress.eventwise |
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Scanning' and email 'scanninguser1@cypress.eventwise' is displayed

    Scenario: 2.7, 2.8: Validate the admin can resend invitation email
        When I click on Configarution button on the right menu
        And I click on Users button on left menu sidebar
        And I click on Add New User button on Users section
        And I input on Create A New User form with following field
            | name       | emailAddress                       |
            | invitation | resendinvitation@cypress.eventwise |
        And I check on Admin checkbox
        And I choose 'English (EN)' on language dropdown
        And I click on create Button on create Admin page
        Then I should see 'User added' note and a new user with name 'Cypress Automation Test' and email 'resendinvitation@cypress.eventwise' is displayed
        And The resend invitation where admin email 'resendinvitation@cypress.eventwise' is displayed
        When I click on resend invitation button where admin user email "resendinvitation@cypress.eventwise"
        Then 'Resend invitation successful' Message is displayed
        #2.8 Validate the resend invitation option is hidden after the admin set his/her password
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a property admin account 'resendinvitation@cypress.eventwise'
        And I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on Configarution button on the right menu
        And I click on Users button on left menu sidebar
        Then The Resend Invitation button where admin email 'resendinvitation@cypress.eventwise' is not exist