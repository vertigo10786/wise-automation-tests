
Feature: 2.1 Validate user can able to upload files
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 2.1 Validate Admin User Company can to able upload excel file
        When I click on Configarution button on the right menu
        And I click on Users button on left menu sidebar
        And I click on the Upload a XLS file button
        And I upload people file 'cypress/fixture/importCompanyUser.xlsx' by clicking on the Open button
        Then I should see a import user list is displayed with following information
            | name                   | emailAddress                          | language | Admin        | ExternalID |
            | Wise Admin             | user+admin01@cypress.eventwise        | en       | admin        | wiseGroup  |
            | Manager with no group  | user+manager01@cypress.eventwise      | fr       | manager      |            |
            | Member with no group   | user+member01@cypress.eventwise       | fr       | member       |            |
            | Workflow no group      | user+workflow01@cypress.eventwise     | de       | workflow     |            |
            | Scanning with no group | user+scanning01@cypress.eventwise     | en       | scanning     |            |
            | Reader with no group   | user+reader01@cypress.eventwise       | en       | reader       |            |
            | Guest Advisor no group | user+guestadvisor01@cypress.eventwise | fr       | guestAdvisor | wiseGroup  |
            | Member group A         | user+manager02@cypress.eventwise      | fr       | member       | wiseGroup  |
            | Member group B         | user+member02@cypress.eventwise       | fr       | member       | Group A    |
            | Workflow group 3       | user+workflow02@cypress.eventwise     | de       | workflow     | wiseGroup  |
            | Scanning group A       | user+scanning02@cypress.eventwise     | en       | scanning     | Group A    |
            | Reader group B         | user+reader02@cypress.eventwise       | en       | reader       | Group B    |
            | Guest Advisor group C  | user+guestadvisor02@cypress.eventwise | fr       | guestAdvisor | Group B    |
            | Admin Has external ID  | user+external01@cypress.eventwise     | it       | admin        |            |
        When I click on Confirm the importation button to confirm upload file
        Then I should see ' 14 Users added! 0 Users deleted!' note and list user imported is displayed
            | name                   | emailAddress                          | administrator | language |
            | Wise Admin             | user+admin01@cypress.eventwise        | YES           | EN       |
            | Manager with no group  | user+manager01@cypress.eventwise      | -             | FR       |
            | Member with no group   | user+member01@cypress.eventwise       | -             | FR       |
            | Workflow no group      | user+workflow01@cypress.eventwise     | -             | DE       |
            | Scanning with no group | user+scanning01@cypress.eventwise     | -             | EN       |
            | Reader with no group   | user+reader01@cypress.eventwise       | -             | EN       |
            | Guest Advisor no group | user+guestadvisor01@cypress.eventwise | -             | FR       |
            | Member group A         | user+manager02@cypress.eventwise      | -             | FR       |
            | Member group B         | user+member02@cypress.eventwise       | -             | FR       |
            | Workflow group 3       | user+workflow02@cypress.eventwise     | -             | DE       |
            | Scanning group A       | user+scanning02@cypress.eventwise     | -             | EN       |
            | Reader group B         | user+reader02@cypress.eventwise       | -             | EN       |
            | Guest Advisor group C  | user+guestadvisor02@cypress.eventwise | -             | FR       |
            | Admin Has external ID  | user+external01@cypress.eventwise     | YES           | IT       |

        When I click on group button on left menu sidebar
        And I click on User&Permisson button where group name 'Group A'
        Then I will be navigated to the page with url contains 'change_user_roles'
        And The user with email 'user+member02@cypress.eventwise' is visible and have 'Member' Role
        And The user with email 'user+scanning02@cypress.eventwise' is visible and have 'Scanning' Role

        When I click on group button on left menu sidebar
        And I click on User&Permisson button where group name 'Group B'
        Then I will be navigated to the page with url contains 'change_user_roles'
        And The user with email 'user+reader02@cypress.eventwise' is visible and have 'Reader' Role
        And The user with email 'user+guestadvisor02@cypress.eventwise' is visible and have 'Guest Advisor' Role

        When I click on group button on left menu sidebar
        And I click on User&Permisson button where group name 'wiseGroup'
        Then I will be navigated to the page with url contains 'change_user_roles'
        And The user with email 'user+manager02@cypress.eventwise' is visible and have 'Member' Role
        And The user with email 'user+workflow02@cypress.eventwise' is visible and have 'Workflow' Role

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I select 'en' language on login page
        When I login with a property admin account 'user+admin01@cypress.eventwise'
        Then 'The user is no longer active in Eventwise' the warning message is displayed