Feature: Validate user can view company detail
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: 1.1 - Validate user can able to view company detail
        When I click Shows button where company name 'Apple'
        Then I should see the company information is displayed with following field
            | company name | Lastname | Firstname | phone      | E-Mail address |
            | Apple        | Test     | Test      | 0998888888 | test@test.com  |