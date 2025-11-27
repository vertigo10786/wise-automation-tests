Feature: 1.4 Lock Company & 1.5 Unlock Company
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: Validate user can able to lock/unlock company
        #1.4 - Lock company
        When I click on the lock button where company name 'Apple'
        And I click on the Confirm button on window popup
        Then I should see the company with name 'Apple' will be locked
        #1.5 - Unlock company
        When I click on the unlock button where company name 'Apple'
        And I click on the Confirm button on window popup
        Then I should see the company with name 'Apple' will be unlocked