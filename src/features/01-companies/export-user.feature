Feature: Export User
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: 1.19 - Validate user can export the user company
        When I click on the Export User button
        Then The export user file with name 'export_users' is downloaded successful