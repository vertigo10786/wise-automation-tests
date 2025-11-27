Feature: 1.6 Open Company
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: 1.6 - Validate user can to open company
        When I click on the open button where company name 'Apple'
        Then I will be navigated to the page with url contains 'users'