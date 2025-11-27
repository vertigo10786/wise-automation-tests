Feature: Validate user can able work with guest and companion
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu

    Scenario: A4.2 - Validate Admin User Company can able to add guest and companions
        When I click Add New Guest Button
        Then I will be navigated to the page with url contains 'create'
        And I input Guest information with below field
            | firstName | lastName | company   | emailAddress          |
            | ew        | wiss     | eventwise | cypresstest@gmail.com |
        And I choose 'en' option on language dropdown
        And I select "Yes" on invite field
        And I select "Yes" on check-in field
        And I click on Save Guest button
        Then I will be navigated to the page with url contains 'guest'
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company   | emailAddress          | language |
            | ew        | wiss     | eventwise | cypresstest@gmail.com | en       |

    Scenario: A4.19 - Validate Admin User Company can able to  edit guest
        When I click on action button where guest email 'cypresstest@gmail.com'
        And I click on edit guest button where guest email 'cypresstest@gmail.com'
        Then I will be navigated to the page with url contains 'edit'
        When I input Guest information with below field
            | firstName | lastName  | company   | emailAddress                |
            | update    | eventwise | EventWise | cypresstestupdate@gmail.com |
        And I choose 'de' option on language dropdown
        And I click on Save Guest button
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName  | company   | emailAddress                | language |
            | update    | eventwise | EventWise | cypresstestupdate@gmail.com | de       |

    Scenario: A4.1,A4.40,A4.41,A4.42 - Validate Admin User Company can able to import guest list and companions
        When I click on import button
        And I upload file 'cypress/fixture/guest-companion.xlsx'
        Then I will be navigated to the page with url contains 'guest'
        When I drag firstname field to firstname collumn
        And I drag lastname field to lastname collumn
        And I drag email field to E-Mail Address collumn
        And I drag company field to company collumn
        And I drag language field to language collumn
        And I drag main_guest field to main guest collumn
        And I click on Confirm the importation button
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company | emailAddress      | language |
            | eventwise | wiss     | 2       | leotest@gmail.com | en       |
        And The guest with email address 'leotest@gmail.com' has not yet been verified
        When I click on action button where guest email 'leotest@gmail.com'
        And I click on Set Email as valid item where guest with email 'leotest@gmail.com'
        Then Email address 'leotest@gmail.com' has been verified and is valid
        And A new companion is create on guest Table with following information
            | firstName | lastName        | company | emailAddress       | language | type      |
            | cypress   | Automation Test | 1       | leotest1@gmail.com | en       | Companion |
        And The Companion name 'cypress' have main guest with below information
            | firstName | lastName | company | emailAddress      |
            | eventwise | wiss     | 2       | leotest@gmail.com |

    Scenario: A4.4 - Validate Admin User Company can able to import guest with categories
        When I click on import button
        And I upload file 'cypress/fixture/Guest - categories.xlsx'
        Then I will be navigated to the page with url contains 'guest'
        When I drag firstname field to firstname collumn
        And I drag lastname field to lastname collumn
        And I drag email field to E-Mail Address collumn
        And I drag language field to language collumn
        And I drag company field to company collumn
        And I drag guest-category field to categories collumn
        And I click on Confirm the importation button
        And I should see guest with category is imported on guest Table with following information
            | guestCategory | firstName | lastName | company | emailAddress       | language |
            | Eventwise     | Eventwise | Event    | Wiss    | leotest2@gmail.com | en       |
            | Cypress       | Cypress   | Test     | Wiss    | leotest3@gmail.com | en       |

    Scenario: A4.5, A10.2 - Validate Admin User Company can able to download guest list and companions
        When I click on Export View button
        Then I should see downloaded file with name "export_guest.xlsx" is downloaded
    @skip
    Scenario: 4.22 - Validate Admin User Company can able to download entry Ticket
        When I click on action button where guest email 'cypresstestupdate@gmail.com'
        And I click on Download Entry Ticket item where guest email 'cypresstestupdate@gmail.com'
        Then I should see downloaded file with name "ticket.pdf" is downloaded

    Scenario: A4.3 - Validate Admin User Company can able to delete guest
        When I click on action button where guest email 'cypresstestupdate@gmail.com'
        And I click on delete button on Guest Action menu where guest email 'cypresstestupdate@gmail.com'
        And I click on the Confirm button on window popup
        Then The Guest with email 'cypresstestupdate@gmail.com' not exist on guest table

    Scenario: A4.9,A4.11 - Validate Guest List can able to sort by FirstName and Lastname
        When I click on the Sort button next to Firstname in Guest table
        Then The 'Firstname' column should be displayed in 'ascending' order in Active people table
        When I click on the Sort button next to Firstname in Guest table
        Then The 'Firstname' column should be displayed in 'descending' order in Active people table
        When I click on the Sort button next to Lastname in Guest table
        Then The 'Lastname' column should be displayed in 'ascending' order in Active people table
        When I click on the Sort button next to Lastname in Guest table
        Then The 'Lastname' column should be displayed in 'descending' order in Active people table