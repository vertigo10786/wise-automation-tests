Feature: Validate Group Feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 2.22 Validate that the user cannot delete groups that contain events
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        Then I will be navigated to the page with url contains 'groups'
        And  The 'Group A' group cannot be deleted

    Scenario: 2.23 Validate that the user can delete groups that not contain events
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        Then I will be navigated to the page with url contains 'groups'
        And The 'Budget' group can be deleted

    Scenario: 2.27 The list of events that belong to this group are displayed
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        And I click on Manage Events Button where group name 'Group A'
        Then I will be navigated to the page with url contains 'show'
        #2.28 Validate that the future event displays in Current/Future
        And The Event name 'Event A - No Nominative' is visible
        #2.29 Validate that the Finished event displays in Finished
        When I click on Finished Tab
        And The Event name 'Cypress Event' is visible

    Scenario: 2.25 Validate the user can change group for event by modifying event
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        And I click on Manage Events Button where group name 'Group A'
        And I click on edit button where event name 'Event A - No Nominative' on group page
        And I select Onsite event type
        And I click on next button on type of event form
        And I select 'Group B' group
        And I click on Next Step Button
        Then I navigate to Guest Form
        When I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Event A - No Nominative" is created
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        And I click on Manage Events Button where group name 'Group A'
        Then I will be navigated to the page with url contains 'show'
        And The Event name 'Event A - No Nominative' is not exist
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        And I click on Manage Events Button where group name 'Group B'
        And The Event name 'Event A - No Nominative' is visible

    Scenario: 2.26 Validate the user can open the user permission page
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        And I click on User&Permisson button where group name 'Group A'
        Then I will be navigated to the page with url contains 'change_user_roles'
        And I should see assign user is displayed with below field
            | userEmail                         |
            | manageruser1@cypress.eventwise    |
            | memberuser1@cypress.eventwise     |
            | memberuser2@cypress.eventwise     |
            | memberuser3@cypress.eventwise     |
            | advisor.test+01@cypress.eventwise |
            | advisor.test+02@cypress.eventwise |
            | controlleruser1@cypress.eventwise |
            | scanninguser1@cypress.eventwise   |


