Feature: 1.7, 1.8, 1.9, 1.10: validate user can able to view Admin list, Add, Edit and Delete Admin user
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account

    Scenario: validate user can able to add admin user
        # 1.20 View Admin User list
        When I click on Admin item on the left menu sidebar
        Then I will be navigated to the page with url contains 'admins'
        And I should see a admin list is displayed with following field
            | name  | emailAddress  |
            | admin | change@me.com |
        # 1.21 Add Admin User
        When I click on Add button on Admin page
        Then I will be navigated to the page with url contains 'create'
        When I input admin user information with following field
            | name                    | emailAddress              | password     | passwordConfirmation |
            | Cypress Automation Test | cypresstest@eventwise.com | Change@me123 | Change@me123         |
        And I click on create Button on create Admin page
        Then I should see a new admin user with name 'Cypress Automation Test' is created on Admin Table
        #Resend Invitation Email
        When I click on resend button where admin user email "cypresstest@eventwise.com"
        Then I should see "Resend invitation successful" note is displayed

        # 1.24 Edit Admin User
        When I click on Edit button where admin name 'Cypress Automation Test'
        And I input admin user information with following field
            | name                         | emailAddress              | password     | passwordConfirmation |
            | Eventwise Cypress Automation | cypresstest@eventwise.com | Change@me123 | Change@me123         |
        And I click on Update Button on edit Admin page
        Then I will be navigated to the page with url contains 'admins'
        And I should see admin user with name 'Cypress Automation Test' is changed to 'Eventwise Cypress Automation'
        #1.23 Delete Admin User
        When I click on Delete button where admin name 'Eventwise Cypress Automation'
        And I click on the Confirm button on window popup
        Then The admin user with name 'Eventwise Cypress Automation' is removed on admin list
