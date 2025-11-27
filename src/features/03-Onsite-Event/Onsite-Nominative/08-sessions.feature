Feature: Validate Event Session
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list

    Scenario: A6.1 - Validate user can add a sessions group
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add session group button
        Then I will be navigated to the page with url contains 'session_groups/create'
        When I input 'SessionsGroup' on Name fields
        And I check on Mandatory sessions checkbox
        And I input '5' on Maximum subscriptions allowed input
        And I click on Create new session category input
        Then I should see a new session group with name 'SessionsGroup' on session group table

        When I click on Add session group button
        Then I will be navigated to the page with url contains 'session_groups/create'
        When I input 'EventSessions' on Name fields
        And I check on Mandatory sessions checkbox
        And I input '5' on Maximum subscriptions allowed input
        And I click on Create new session category input
        Then I should see a new session group with name 'EventSessions' on session group table

        When I click on Add session group button
        Then I will be navigated to the page with url contains 'session_groups/create'
        When I input 'SubscribeForm' on Name fields
        And I check on Mandatory sessions checkbox
        And I input '5' on Maximum subscriptions allowed input
        And I click on Create new session category input
        Then I should see a new session group with name 'SubscribeForm' on session group table

    Scenario: A6.2 - Validate user can edit a sessions group
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on edit button where session group name 'EventSessions'
        And I input 'EventSessionsUpdate' on Name fields
        And I click on Create new session category input
        Then I should see a new session group with name 'EventSessionsUpdate' on session group table

    Scenario: A6.6 - Validate user can add a session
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

        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr  | nameDe  | nameEn  | nameIt       | labelFr    | labelDe    | labelEn    | labelIt    |
            | Cypress | Cypress | Cypress | EventWise-en | Cypress-fr | Cypress-de | Cypress-en | Cypress-it |
        And I input '5' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I click on create new session button
        Then I should see a session with name 'Cypress' visible on session table

        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr  | nameDe  | nameEn  | nameIt  | labelFr    | labelDe    | labelEn    | labelIt    |
            | Session | Session | Session | Session | Session-fr | Session-de | Session-en | Session-it |
        And I input '5' on Place input
        And I input '5' on Place input
        And I select 'SessionsGroup' Option on Sessions Categories Dropdown
        And I click on create new session button
        Then I should see a session with name 'Session' visible on session table

        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr       | nameDe       | nameEn       | nameIt       | labelFr         | labelDe         | labelEn              | labelIt              |
            | adminSession | adminSession | adminSession | adminSession | adminSession-fr | adminSession-de | adadminSessionmin-en | adadminSessionmin-it |
        And I input '5' on Place input
        And I click on create new session button
        Then I should see a session with name 'adminSession' visible on session table

        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr | nameDe | nameEn | nameIt | labelFr  | labelDe  | labelEn  | labelIt  |
            | admin  | admin  | admin  | admin  | admin-fr | admin-de | admin-en | admin-it |
        And I input '5' on Place input
        And I click on create new session button
        Then I should see a session with name 'admin' visible on session table

    Scenario: A6.18 - Validate display session label
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see session label displayed with below field
            | reserved  | participated |
            | admin     | admin        |
            | EventWise | EventWise    |
            | Cypress   | Cypress      |
            | Session   | Session      |

    Scenario: A6.8 - Validate user can edit a sessions
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on edit button where session name 'adminSession'
        And I input 'adminSession Update' on Name fields
        And I click on update session button
        Then I should see a session with name 'adminSession Update' visible on session table

    Scenario: A 6.15, A 6.16, A 6.17 - Validate verify label of session
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on edit button where session name 'admin'
        Then I verify the Label inputs is mandatory
        When I input 'Ev-wise@123' on label inputs
        And I click on update session button
        Then I should see the label of session name 'admin' is changed to 'Ev-wise@123'

    Scenario: Validate user can save session control
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I check on Mandatory sessions checkbox
        And I input '5' on Maximum subscriptions allowed input
        And I check on Show Place Remaining checkbox
        And I click on Save Sessions button

    Scenario: A6.3 - Validate user can delete a sessions group
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on delete button where session group name 'EventSessionsUpdate'
        Then The session group with name 'EventSessionsUpdate' not exist on session group table

    Scenario: A6.7 - Validate user can delete a sessions
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on delete button where session name 'adminSession Update'
        And I click on confirm delete button on delete session modal
        Then The session with name 'adminSession Update' not exist on session table

    Scenario: A4.35, A4.36 - Validate session list of the event
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest@gmail.com'
        And I click on edit guest button where guest email 'leotest@gmail.com'
        Then I will be navigated to the page with url contains 'edit'
        And I should see the Session Tab next to Email tab in Guest detail is visible
        When I click on Session Tab
        Then I should see remaining places field visible
        When I check on the session name 'EventWise' on session field
        And I click on validate button
        Then 'Modifications saved' Message is displayed

    Scenario:  A4.37,A4.38, A4.39 - Validate guest page reflect the new data
        When I visit minisite page
        And I click on 'SubscribeEn' tab
        #A6.19 Validate the remaining places
        Then I should see remaining places field visible
        When I input on input field with following information
            | firstName | lastName | email                  | company |
            | Admin     | Test     | admintest@eventwise.ch | OWT     |
        #A6.10 Validate the sessions display in subscription form
        And I check on the session name 'EventWise' on session field
        And I check on the session name 'Cypress' on session field
        And I check on the session name 'Session' on session field
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company | emailAddress           | language |
            | Admin     | Test     | OWT     | admintest@eventwise.ch | en       |

    Scenario: A6.4 Validate Re-order session
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on the 'EventWise' session and drag them to 'Cypress' session
        Then The 'EventWise' session is displayed above the 'Cypress' session
        When I click on the 'Session' session and drag them to 'admin' session
        Then I should see the 'Session' session not be dropped

    Scenario: A6.5 Validate Re-order session group
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on the 'SessionsGroup' session categories and drag them to 'SubscribeForm' session categories
        Then The 'SessionsGroup' session categories sucessfull dragged to 'SubscribeForm' session categories

    Scenario: A6.20 Validate the Timetable Tab is displayed on the Session section
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the timetable tab is visible

    Scenario: A6.21 Validate create session category
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see the add session group button is visible
        When I click on Timetable Tab on session section
        Then I will be navigated to the page with url contains 'timeline'
        And The add session group button is not exist

    Scenario: A6.22 Validate Default color
        When I click on sessions item on left sidebar menu
        When I click on Add session group button
        Then I will be navigated to the page with url contains 'session_groups/create'
        And Default background color is Blue and text color is white
        When I select on yellow color
        Then I should see the Yellow color is selected
        When I input 'AgendaView' on Name fields
        And I check on Mandatory sessions checkbox
        And I input '5' on Maximum subscriptions allowed input
        And I click on Create new session category input
        Then I should see a new session group with name 'AgendaView' on session group table

    Scenario: A6.23 Validate create session with datetime in the Details Tab
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr    | nameDe    | nameEn    | nameIt    | labelFr   | labelDe   | labelEn   | labelIt   |
            | DetailTab | DetailTab | DetailTab | DetailTab | DetailTab | DetailTab | DetailTab | DetailTab |
        And I input '5' on Place input
        And I select 'AgendaView' Option on Sessions Categories Dropdown
        And I click on add Date time button
        And I type '2' on Start date input
        And I type '7' on end date input
        And I click on create new session button
        Then 'Cannot create a session outside the event date range' Message is displayed
        And I type '3' on end date input
        And I click on create new session button
        Then I should see a session with name 'DetailTab' visible on session table
        #A6.28: Validate the Dates column is displayed next to the Label column
        And The Dates Columns where 'DetailTab' session is displayed with following field
            | startDate | startTime | endDate | endTime |
            | 2         | 0         | 3       | 0       |

    Scenario: A6.24 Validate create session with datetime in the TimeTable Tab
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Timetable Tab on session section
        And I select Day view
        And I click on '5' date and time
        And I input on input fields with following information
            | nameFr    | nameDe    | nameEn    | nameIt    | labelFr   | labelDe   | labelEn   | labelIt   |
            | timetable | timetable | timetable | timetable | timetable | timetable | timetable | timetable |
        And I input '5' on Place input
        And I select 'AgendaView' Option on Sessions Categories Dropdown
        And I type '7' on end date input
        And I click on add button on session modal
        Then 'Cannot create a session outside the event date range' Message is displayed

    Scenario: A6.25 Validate The session displays the color of the Session Categories that the user selected earlier
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Timetable Tab on session section
        And I select Day view
        And I click on '5' date and time
        And I input on input fields with following information
            | nameFr    | nameDe    | nameEn    | nameIt    | labelFr   | labelDe   | labelEn   | labelIt |
            | timetable | timetable | timetable | timetable | timetable | timetable | timetable | labelEn |
        And I input '5' on Place input
        And I select 'AgendaView' Option on Sessions Categories Dropdown
        And I click on add button on session modal
        And A session with name 'timetable' is visibile
        And The session displays the color of the Session Categories that the user selected earlier

    Scenario: A6.26, A6.27 Validate Start day and time must before and date and time
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I click on add Date time button
        And I type '3' on Start date input
        And I type '2' on end date input
        Then 'End date and time must be after start date and time.'. Message is displayed below End Date Field
        When I type '2' on end date input
        And I type '2' on Start time Input
        And I type '1' on End time input
        Then 'Start date and time must be before end date and time'. Message is displayed below Start Date Field

    Scenario: A6.29 Validate multiple sessions can be added to the same time slot
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Add Sessions button
        And I input on input fields with following information
            | nameFr   | nameDe   | nameEn   | nameIt   | labelFr  | labelDe  | labelEn  | labelIt  |
            | SameTime | SameTime | SameTime | SameTime | SameTime | SameTime | SameTime | SameTime |
        And I input '5' on Place input
        And I select 'AgendaView' Option on Sessions Categories Dropdown
        And I click on add Date time button
        And I type '2' on Start date input
        And I type '3' on end date input
        Then 'Warning, a session is already registered on the same time slot: DetailTab' the warning message is shown
        And I click on create new session button
        Then I should see a session with name 'SameTime' visible on session table

    Scenario: A6.30, A6.31 Validate the user cannot register for two sessions in the same time slot
        When I visit minisite page
        And I click on 'SubscribeEn' tab
        When I input on input field with following information
            | firstName | lastName | email                      | company |
            | SameTime  | SameTime | SameTime@cypress.eventwise | OWT     |
        And I check on the session name 'DetailTab' on session field
        And I check on the session name 'EventWise' on session field
        And I check on the session name 'SameTime' on session field
        And I click on validate button on register form
        Then 'Cannot register for the sessions in the same time slot' Message is displayed
        When I click on Plus button
        And I input on the companion field with following information
            | firstName | lastName  | email                       | company |
            | companion | companion | companion@cypress.eventwise | OWT     |
        And I check on the session companion name 'DetailTab' on session field
        And I check on the session companion name 'EventWise' on session field
        And I check on the session companion name 'SameTime' on session field
        And I click on validate button on register form
        Then 'Cannot register for the sessions in the same time slot' Message is displayed

    Scenario: A6.33 Validate user can edit the sesion on timetable
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Timetable Tab on session section
        And I click on session with name 'timetable' on Timetable
        And I input on input fields with following information
            | nameFr  | nameDe  | nameEn  | nameIt  | labelFr | labelDe | labelEn | labelIt |
            | session | session | session | session | session | session | session | session |
        And I click on add button on session modal
        And A session with name 'session' is visibile

    Scenario: A6.34 Validate user can Delete the sesion on timetable
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Timetable Tab on session section
        And I click on session with name 'session' on Timetable
        And I click on Delete buton on session modal
        And I click on confirm delete button on delete session modal
        Then 'Session deleted successfully' Message is displayed

    Scenario: A6.36 Validate the default view and the navigate button
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Timetable Tab on session section
        Then I should see the Week view is the default view
        And The Next, Prevous, Today button is visibile

    Scenario: A6.39 Validate User can view the session in agenda view
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest2@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'leotest2@gmail.com'
        Then I will be navigated to the page with url contains 'subscribe'
        And The session with name 'DetailTab' should include with below datetime field
            | startDate | startTime | endDate | endTime |
            | 2         | 0         | 3       | 0       |
        When I click on Timetable Tab on session section
        And A session with name 'DetailTab' is visibile

    Scenario: A6.35 Validate delete/edit a session with registered guests
        When I visit minisite page
        And I click on 'SubscribeEn' tab
        When I input on input field with following information
            | firstName | lastName | email                            | company |
            | Session   | Test     | sessiontest123@cypress.eventwise | OWT     |
        And I check on the session name 'EventWise' on session field
        And I check on the session name 'DetailTab' on session field
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on edit button where session name 'DetailTab'
        Then The warning message is displayed  with below content
            | content        |
            | WarningMessage |
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on delete button where session name 'DetailTab'
        Then The warning message is displayed  with below content
            | content        |
            | WarningMessage |