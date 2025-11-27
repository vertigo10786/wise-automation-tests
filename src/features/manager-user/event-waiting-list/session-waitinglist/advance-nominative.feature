Feature: Validate event waitinglist: Manual payment - Simple - Nominative
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'

    Scenario: Validate Admin User Company can able to create Manager - Advance - Session waitnglist event
        When I click on event button on the right menu
        And I click on Add Event button
        Then I will be navigated to the page with url contains 'create'
        When I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I check "de" language checkbox
        And I check "en" language checkbox
        And I check "it" language checkbox
        And I input on the fields of General information with below information
            | name                                   | description  | address        | startDate | startTime | endDate | endTime |
            | Manager - Advance - Session waitnglist | Waiting List | Han Thuyen, DN | 1         | 8         | 5       | 10      |
        And I select 'Forum' on Type dropdown
        And I select 'AdminCategories' on categories dropdown
        And I select 'Group A' group
        And I check on Event Public checkbox
        And I click on Next Step Button
        Then I navigate to Guest Form
        And I should see required field visibile
        When I input '6' on Nunber of Place Input
        And I input '3' on Max companions per guest input
        And I check on Acitve the waiting list checkbox
        And I check on Enabe support of nominative companions checkbox
        And I check on Allow guests to modify their registration checkbox
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I active Advance mode
        And I click on Next button on Minisite form
        Then I navigate to Option Form
        When I input on contact information form with below field
            | firstName | lastName        | email                       |
            | Eventwise | Automation Test | eventwisetest@eventwise.com |
        And I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Manager - Advance - Session waitnglist" is created
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on the button Create a minisite
        Then I will be navigated to the page with url contains 'create'
        When I input 'Manager - Advance - Sesion Watinglist checklist' on Title input
        And I input 'manager-session-checklist' on Access Url input
        And I click on Create button
        And I click on Add Page button
        And I choose 'en' option on page language dropdown
        Then I will be navigated to the page with url contains 'create'
        When I input 'SubscribeEn' on Name input
        And I choose 'Subscribe form' on page content type dropdown
        And I click on save button
        Then I should see 'Page successfully created.' note is displayed
        When I click on Subcribe Form item on left menu sidebar
        Then I will be navigated to the page with url contains 'subscribeForm/edit'
        When I check on I acknowledge checkbox
        And I click on confirm button on confirm modal
        When I click on Edit Setting Button on subscribe form
        And I check on alow Modification of standard fields checkbox
        And I input 'The guest limit has been reached' on Message - Event fully booked input
        And I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on import button
        And I upload file 'cypress/fixture/GuestManagerCompanion.xlsx'
        Then I will be navigated to the page with url contains 'guest'
        When I drag firstname field to firstname collumn
        And I drag lastname field to lastname collumn
        And I drag email field to E-Mail Address collumn
        And I drag language field to language collumn
        And I drag company field to company collumn
        And I drag main_guest field to main guest collumn
        And I click on Confirm the importation button
        Then I will be navigated to the page with url contains 'guest'

    Scenario: Validate check/ uncheck Active the waiting list checkbox in session form
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add session group button
        Then I will be navigated to the page with url contains 'session_groups/create'
        When I input 'SessionsGroup' on Name fields
        And I check on Mandatory sessions checkbox
        And I input '5' on Maximum subscriptions allowed input
        And I click on Create new session category input
        Then I should see a new session group with name 'SessionsGroup' on session group table
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr              | nameDe              | nameEn              | nameIt              | labelFr    | labelDe    | labelEn    | labelIt    |
            | Session Waitinglist | Session Waitinglist | Session Waitinglist | Session Waitinglist | Session-fr | Session-de | Session-en | Session-it |
        And I input '1' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I click on create new session button
        Then I should see a session with name 'Session Waitinglist' visible on session table
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+1@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I check on the session name 'Session Waitinglist' on session field
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        And The session checkbox where session 'Session Waitinglist' is disabled
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        And I click on edit button where session name 'Session Waitinglist'
        And I check on Active the waitinglist checkbox on session form
        And I click on update session button
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the timetable tab is visible
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        And I should see the Grey section displayed underneath the session
        When I check on the session name 'Session Waitinglist' on session waiting list
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And The session watinglist section is displayed at the end of the table
        When I click on sessions item on left sidebar menu
        Then The Number on Waiting list is visible on session section
        When I click on edit button where session name 'Session Waitinglist'
        Then The Actice the Waitinglist is disabled

    Scenario: Validate Register guest ( HAVE enough places - HAVE enough session places )
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr       | nameDe       | nameEn       | nameIt       | labelFr      | labelDe      | labelEn      | labelIt      |
            | sessiontest1 | sessiontest1 | sessiontest1 | sessiontest1 | sessiontest1 | sessiontest1 | sessiontest1 | sessiontest1 |
        And I input '2' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I check on Active the waitinglist checkbox on session form
        And I click on create new session button
        Then I should see a session with name 'sessiontest1' visible on session table
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist3@cypress.eventwise | OWT     |
        And I check on the session name 'sessiontest1' on session field
        Then I should see the Grey section displayed underneath the session
        When I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+3@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist3@cypress.eventwise'

    Scenario: Validate Register guest ( HAVE enough places - NO remaining session places )
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+4@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+4@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist4@cypress.eventwise | OWT     |
        And I check on the session name 'sessiontest1' on session waiting list
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+4@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist4@cypress.eventwise'
        And The sessiontest1 waitinglist block where where guest email 'waitngList+4@cypress.eventwise' have value '1'
        And The sessiontest1 waitinglist block where where companion email 'waitinglist4@cypress.eventwise' have value '1'

    Scenario: Validate Register guest ( NO remaining places - HAVE enough session places )
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr       | nameDe       | nameEn       | nameIt       | labelFr      | labelDe      | labelEn      | labelIt      |
            | sessiontest2 | sessiontest2 | sessiontest2 | sessiontest2 | sessiontest2 | sessiontest2 | sessiontest2 | sessiontest2 |
        And I input '2' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I check on Active the waitinglist checkbox on session form
        And I click on create new session button
        Then I should see a session with name 'sessiontest2' visible on session table
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+5@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+5@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist5@cypress.eventwise | OWT     |
        And I check on the session name 'sessiontest2' on session field
        And I click on validate button on register form
        Then 'Registration on the waiting list' notification message is visible
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the Subscribed block where Session 'sessiontest2' have value '2'
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the waiting list checkbox where guest email 'waitngList+5@cypress.eventwise' and companion email 'waitinglist5@cypress.eventwise' is checked and have value '1'

    Scenario: Validate Register guest ( NO remaining places - NO remaining session places )
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+6@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist6@cypress.eventwise | OWT     |
        And I check on the session name 'sessiontest2' on session waiting list
        And I click on validate button on register form
        Then 'Registration on the waiting list' notification message is visible
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the Number on waitinglist block where Session 'sessiontest2' have value '2'
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the waiting list checkbox where guest email 'waitngList+6@cypress.eventwise' and companion email 'waitinglist6@cypress.eventwise' is checked and have value '2'

    Scenario: Validate Register guest ( NOT ENOUGH PLACES + HAVE ENOUGH SESSION PLACE )
        When I click on event button on the right menu
        And I click on edit button where event name "Manager - Advance - Session waitnglist"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        When I input '7' on Nunber of Place Input
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr       | nameDe       | nameEn       | nameIt       | labelFr      | labelDe      | labelEn      | labelIt      |
            | sessiontest3 | sessiontest3 | sessiontest3 | sessiontest3 | sessiontest3 | sessiontest3 | sessiontest3 | sessiontest3 |
        And I input '2' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I check on Active the waitinglist checkbox on session form
        And I click on create new session button
        Then I should see a session with name 'sessiontest3' visible on session table
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+7@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+7@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist7@cypress.eventwise | OWT     |
        And I check on the session name 'sessiontest3' on session field
        And I click on validate button on register form
        Then 'Registration on the waiting list' notification message is visible
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the Subscribed block where Session 'sessiontest3' have value '2'
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the waiting list checkbox where guest email 'waitngList+7@cypress.eventwise' and companion email 'waitinglist7@cypress.eventwise' is checked and have value '3'

    Scenario: Validate Register guest ( NOT ENOUGH PLACES + NO REMAINING SESSION PLACES)
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+8@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+8@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist8@cypress.eventwise | OWT     |
        And I check on the session name 'sessiontest3' on session waiting list
        And I click on validate button on register form
        Then 'Registration on the waiting list' notification message is visible
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the Number on waitinglist block where Session 'sessiontest3' have value '2'
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the waiting list checkbox where guest email 'waitngList+8@cypress.eventwise' and companion email 'waitinglist8@cypress.eventwise' is checked and have value '4'

    Scenario: Validate Modify guest ( HAS enough session places + Subscribe Mor Session)
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr | nameDe | nameEn | nameIt | labelFr | labelDe | labelEn | labelIt |
            | modify | modify | modify | modify | modify  | modify  | modify  | modify  |
        And I input '2' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I check on Active the waitinglist checkbox on session form
        And I click on create new session button
        Then I should see a session with name 'modify' visible on session table
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+1@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                           | company |
            | waitingList | Test     | waitinglist01@cypress.eventwise | OWT     |
        And I check on the session name 'modify' on session field
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist01@cypress.eventwise'

    Scenario: Validate Modify guest ( NO remaining session places + Subscribe Mor Session)
        When I click on event button on the right menu
        And I click on edit button where event name "Manager - Advance - Session waitnglist"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        When I input '8' on Nunber of Place Input
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                           | company |
            | waitingList | Test     | waitinglist02@cypress.eventwise | OWT     |
        And I check on the session name 'modify' on session waiting list
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist01@cypress.eventwise'
        And I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the Number on waitinglist block where Session 'modify' have value '2'

    Scenario: Validate Decline guest + companion with session and session place becomes available
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I check on declined checkbox where guest email 'waitngList+1@cypress.eventwise'
        And I click on confirm button on confirm modal
        Then I should see the Declined checkbox is checked where guest email 'waitngList+1@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+5@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist5@cypress.eventwise'

    Scenario: Validate Delete guest + companion with session and session place becomes available
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Advance - Session waitnglist" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on delete button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then The Guest with email 'waitngList+2@cypress.eventwise' not exist on guest table
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+6@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist6@cypress.eventwise'

    Scenario:  Validate Descrease/Inscrease the number of place
        When I click on event button on the right menu
        And I click on edit button where event name "Manager - Advance - Session waitnglist"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        When I input '3' on Nunber of Place Input
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then 'The number of places needs to be greater than or equal to the number being subscribed' Message is displayed
        When I click on Back button
        Then I navigate to Option Form
        When I click on Back button
        Then I navigate to Minisite Form
        When I click on Back button
        Then I navigate to Guest Form
        When I input '10' on Nunber of Place Input
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        Then I should see the Subscribed checkbox is checked where guest email 'waitngList+7@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist7@cypress.eventwise'