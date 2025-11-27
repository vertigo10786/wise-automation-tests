Feature: 1.26 log out
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: Validate user can able to log out
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page