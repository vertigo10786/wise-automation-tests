Feature: Validate Group Feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 2.15 Validate default group
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        Then I will be navigated to the page with url contains 'groups'
        Then I should see the group with name 'Default' is visible
        #2.20 Validate the default group cannot be deleted
        And The 'Default' group cannot be deleted

    Scenario: 2.16 Validate user can rename default group
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        When I click on Edit button where group name 'Default'
        And I input on group input with following field
            | name      | description   |
            | wiseGroup | Default Group |
        And I click on Update button on group edit page
        Then I should see the group with name 'Default' is changed to 'wiseGroup'

    Scenario: Validate user can able to Add, Edit, Delete Group
        #2.17 Add Group
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        And I click on Create a new group button
        And I input on group input with following field
            | name  | description |
            | Admin | Admin       |
        And I click on Create a new group button on group create page
        Then I should see a new group with name 'Admin' is created
        When I click on Create a new group button
        And I input on group input with following field
            | name    | description |
            | Group A | Group       |
        And I click on Create a new group button on group create page
        Then I should see a new group with name 'Group A' is created
        When I click on Create a new group button
        And I input on group input with following field
            | name    | description |
            | Group B | Group       |
        And I click on Create a new group button on group create page
        Then I should see a new group with name 'Group B' is created
        When I click on Create a new group button
        And I input on group input with following field
            | name     | description |
            | Approval | Group       |
        And I click on Create a new group button on group create page
        Then I should see a new group with name 'Approval' is created
        #2.18 Edit Group
        When I click on Edit button where group name 'Admin'
        And I input on group input with following field
            | name       | description |
            | Edit Group | Edit Admin  |
        And I click on Update button on group edit page
        Then I should see the group with name 'Admin' is changed to 'Edit Group'
        #2.19,2.23 Delete Group
        When I click on Delete button where group name 'Edit Group'
        Then The 'Edit Group' group is removed

    Scenario: 2.37 Validate that the user can set a role to multiple users at once
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        And I click on Manage Events Button where group name 'Group A'
        Then I will be navigated to the page with url contains 'show'
        When I click on Group User button
        Then I will be navigated to the page with url contains 'change_user_roles'
        When I click on Add Button on permission page
        Then  I will be navigated to the page with url contains 'assign_users'
        When I input 'member' on User Email input
        Then I should see 'memberuser1@cypress.eventwise' user email is visible
        When I check on checkbox where email
            | email                         |
            | memberuser1@cypress.eventwise |
            | memberuser2@cypress.eventwise |
            | memberuser3@cypress.eventwise |
        When I input 'manager' on User Email input
        Then I should see 'manageruser1@cypress.eventwise' user email is visible
        When I check on checkbox where email
            | email                          |
            | manageruser1@cypress.eventwise |
        When I input 'advisor' on User Email input
        And I check on checkbox where email
            | email                             |
            | advisor.test+01@cypress.eventwise |
            | advisor.test+02@cypress.eventwise |
        When I input 'controller' on User Email input
        And I check on checkbox where email
            | email                             |
            | controlleruser1@cypress.eventwise |
        When I input 'scanning' on User Email input
        And I check on checkbox where email
            | email                           |
            | scanninguser1@cypress.eventwise |
        And I click on Asign Button
        Then I will be navigated to the page with url contains 'change_user_roles'
        And I should see assign user is displayed with below field
            | userEmail                         |
            | manageruser1@cypress.eventwise    |
            | memberuser1@cypress.eventwise     |
            | memberuser2@cypress.eventwise     |
            | memberuser3@cypress.eventwise     |
            | advisor.test+01@cypress.eventwise |

        When I select 'Manager' on Role dropdown where email 'manageruser1@cypress.eventwise'
        And I select 'Member' on Role dropdown where email 'memberuser1@cypress.eventwise'
        And I select 'Member' on Role dropdown where email 'memberuser2@cypress.eventwise'
        And I select 'Member' on Role dropdown where email 'memberuser3@cypress.eventwise'
        And I select 'Guest Advisor' on Role dropdown where email 'advisor.test+01@cypress.eventwise'
        And I select 'Guest Advisor' on Role dropdown where email 'advisor.test+02@cypress.eventwise'
        And I select 'Workflow' on Role dropdown where email 'controlleruser1@cypress.eventwise'
        And I select 'Scanning' on Role dropdown where email 'scanninguser1@cypress.eventwise'
        And I click on Save Button on change user role page
        Then I will be navigated to the page with url contains 'change_user_roles'

    Scenario: Validate that the user can be set role for multiple groups
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        Then I will be navigated to the page with url contains 'groups'
        When I click on Manage Events Button where group name 'Group B'
        Then I will be navigated to the page with url contains 'show'
        When I click on Group User button
        Then I will be navigated to the page with url contains 'change_user_roles'
        When I click on Add Button on permission page
        Then  I will be navigated to the page with url contains 'assign_users'
        When I check on select all checkbox
        And I click on Asign Button
        Then I will be navigated to the page with url contains 'change_user_roles'
        When I select 'Manager' on Role dropdown where email 'manageruser1@cypress.eventwise'
        When I select 'Workflow' on Role dropdown where email 'controlleruser1@cypress.eventwise'
        When I select 'Member' on Role dropdown where email 'memberuser1@cypress.eventwise'
        When I select 'Member' on Role dropdown where email 'memberuser2@cypress.eventwise'
        When I select 'Member' on Role dropdown where email 'memberuser3@cypress.eventwise'
        When I select 'Reader' on Role dropdown where email 'readeruser1@cypress.eventwise'
        And I click on Save Button on change user role page
        Then I will be navigated to the page with url contains 'change_user_roles'
