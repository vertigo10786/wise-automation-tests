Feature: Validate Event Session
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Event A - No Nominative" on event list

    Scenario: Validate user can add a sessions group
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add session group button
        Then I will be navigated to the page with url contains 'session_groups/create'
        When I input 'SessionsGroup' on Name fields
        And I check on Mandatory sessions checkbox
        And I input '5' on Maximum subscriptions allowed input
        And I click on Create new session category input
        Then I should see a new session group with name 'SessionsGroup' on session group table

    Scenario: Validate user can add a session
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr    | nameDe    | nameEn    | nameIt    | labelFr      | labelDe      | labelEn      | labelIt      |
            | EventWise | EventWise | EventWise | EventWise | EventWise-fr | EventWise-de | EventWise-en | EventWise-It |
        And I input '5' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I click on create new session button
        Then I should see a session with name 'EventWise' visible on session table

    Scenario: Validate the sessions display in subscription form
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guest.test1@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'guest.test1@gmail.com'
        Then I will be navigated to the page with url contains 'subscribe'
        And The session name 'EventWise' is visible on session field

    Scenario: Validate the remaining place
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guest.test1@gmail.com'
        And I click on edit guest button where guest email 'guest.test1@gmail.com'
        Then I will be navigated to the page with url contains 'edit'
        When I click on Session Tab
# Then I should see remaining places field visible'
