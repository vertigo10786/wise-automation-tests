Feature: Delete Company
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: 1.3 - Validate user can able to delete company
        When I click on the delete button where company name 'EW'
        # And I click on the Confirm button on window popup
        Then The company with name 'EW' not exist on table board