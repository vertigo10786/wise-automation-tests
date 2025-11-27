Feature: Validate user can able to delete company guest
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: A2.14, A2.18, A2.19 - Validate edit company guest
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on edit guest button where guest email 'guestcompany+1@gmail.com' on Guest company table
        Then I will be navigated to the page with url contains 'edit'
        When I input on information tab with below field
            | firstName | lastName | Company |
            | CYPRESS   | test     | OWT     |
        And I click on Update button on information tab
        Then I should see the firstName of guest email 'guestcompany+1@gmail.com' have edit to 'CYPRESS' successfully

    Scenario: 6.11, 6.12, 6.13 - Validate delete company guest
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on delete guest button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on Delete the guest in this list only button
        Then The Guest with email 'guestcompany+1@gmail.com' not exist on company guest table
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the guest with email 'guestcompany+1@gmail.com' is visible
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guestcompany+2@gmail.com' on Guest company table
        And I click on delete guest button where guest email 'guestcompany+2@gmail.com' on Guest company table
        And I click on Delete the guest all events button
        Then The Guest with email 'guestcompany+2@gmail.com' not exist on company guest table
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And The Guest with email 'guestcompany+2@gmail.com' not exist on guest table

    Scenario: 6.7 , 6.8 - Validate Delete All Company guest
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on Delete All button
        And I click on Delete all guests in this list only Button
        And I should see All guests are removed
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the guests belong to 'Default' and 'Eventwise' guest list are visible

        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on Delete All button
        And I click on Delete all guest in all events Button
        Then I should see All guests are removed
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see no guests belong to  'Default' and 'Eventwise' guest list not exist