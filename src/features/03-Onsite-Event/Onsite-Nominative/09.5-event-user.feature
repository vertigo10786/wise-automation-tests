Feature: Validate user can able work with guest and companion
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: A11.1 - Validate that the user can link a user to an event
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on User Item on left menu Background
        Then I should see assign user is displayed with below field
            | userEmail                      |
            | manageruser1@cypress.eventwise |
            | memberuser1@cypress.eventwise  |
            | memberuser2@cypress.eventwise  |
            | memberuser3@cypress.eventwise  |

    Scenario: A11.3 - Validate that the user can set role for each users in the Event users
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on User Item on left menu Background
        Then I will be navigated to the page with url contains 'change_user_roles'
        When I click on Role dropdown where email 'memberuser2@cypress.eventwise'
        Then I should see a list role on role dropdown is displayed with below informartion
            | role     |
            | Reader   |
            | Workflow |
            | Scanning |
            | Member   |
            | Manager  |
        When I select 'Workflow' on Role dropdown where email 'memberuser2@cypress.eventwise'
        And I select 'Scanning' on Role dropdown where email 'memberuser3@cypress.eventwise'
        And I click on Save Button on change user role page
        And I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a property admin account 'memberuser3@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        Then I should see the left menu bar is displayed with below item
            | item         |
            | CheckIn      |
            | Entry Ticket |

    Scenario: A11.3 - Validate that the user can set role for each users in the Event users
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on User Item on left menu Background
        Then I will be navigated to the page with url contains 'change_user_roles'
        When I click on Delete button where user email 'memberuser3@cypress.eventwise'
        Then I should see the email 'memberuser3@cypress.eventwise' is removed
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a property admin account 'memberuser3@cypress.eventwise'
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        Then I cant access to this event, the 'This action is not allowed.' Message is visibile
