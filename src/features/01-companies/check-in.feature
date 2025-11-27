Feature: User can able to check in
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: 1.25 - Validate user can able to check in
        When I click on the Check In item on the menu item bar
        Then I will be navigated to the page with url contains 'checkin'
