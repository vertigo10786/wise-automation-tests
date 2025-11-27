Feature: Validate guest advisor permission
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a guest advisor account 'advisor.test+01@cypress.eventwise'

    Scenario: 7.1 Validate the user can view event list
        Then I will be navigated to the page with url contains 'events'
        And The event 'Eventwise Event' should have only Open button

    Scenario: 7.2 Validate the user can filter events by group, category
        When I click on event button on the right menu
        And I click on Filter by group Button
        Then The list of group is displayed with below information
            | groupName |
            | Group A   |
            | Group B   |
        When I check on checkbox where group name 'Group B'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName               | type  | group   |
            | Event A - No Nominative | Forum | Group B |
            | Virtual Event           | Forum | Group B |
        When I uncheck on checkbox where group name 'Group B'
        When I check on checkbox where group name 'Group A'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
            | Simple Event    | Forum | Group A |

        ## Validate the filter work as expected with categories
        When I click on event button on the right menu
        And I click on Filter by category Button
        Then The list of categories is displayed with below information
            | categories      |
            | AdminCategories |
            | Wise            |

        When I check on checkbox where category name 'AdminCategories'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
            | Simple Event    | Forum | Group A |
        When I uncheck on checkbox where category name 'AdminCategories'
        When I check on checkbox where category name 'Wise'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName               | type  | group   |
            | Event A - No Nominative | Forum | Group B |

    Scenario: 7.3 Validate the user can view event daskboard
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        Then I will be navigated to the page with url contains 'event'

    Scenario: 7.5 Validate user can import guest list
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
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
        #7.4 Validate the user can view the guests and companions list that is linked to them
        And The guest email 'leotest@gmail.com' will be linked to guest Advisor 'advisor.test+01'

    Scenario: 7.6 Validate the user can add a new guest by manually adding
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I click Add New Guest Button
        Then I will be navigated to the page with url contains 'create'
        And I input Guest information with below field
            | firstName | lastName | company | emailAddress      |
            | Advisor   | guest    | wiss    | advisor@gmail.com |
        And I choose 'en' option on language dropdown
        And I select "Yes" on invite field
        And I select "Yes" on check-in field
        And I click on Save Guest button
        Then I will be navigated to the page with url contains 'guest'
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company | emailAddress      | language |
            | Advisor   | guest    | wiss    | advisor@gmail.com | en       |
        And The guest email 'advisor@gmail.com' will be linked to guest Advisor 'advisor.test+01'

    Scenario: 7.7 Validate the user can Edit guest and companion
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'advisor@gmail.com'
        And I click on edit guest button where guest email 'advisor@gmail.com'
        Then I will be navigated to the page with url contains 'edit'
        When I input Guest information with below field
            | firstName | lastName | company | emailAddress        |
            | update    | guest    | Nova    | advisor+1@gmail.com |
        And I choose 'en' option on language dropdown
        And I click on Save Guest button
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company | emailAddress        | language |
            | update    | guest    | Nova    | advisor+1@gmail.com | en       |

    Scenario: 7.8 Validate the user can Delete guest and companion
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'advisor+1@gmail.com'
        And I click on delete button on Guest Action menu where guest email 'advisor+1@gmail.com'
        And I click on the Confirm button on window popup
        Then The Guest with email 'advisor+1@gmail.com' not exist on guest table

    Scenario: 7.9 Validate user can view Event, Email, and Session Tab
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        And I should see a new session group with name 'SubscribeForm' on session group table
        And I should see a session with name 'DetailTab' visible on session table
        And The Edit Button, Delete button where session name 'DetailTab' not exist

    Scenario: 7.10 Validate user can export guest list
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on Export View button
        Then I should see downloaded file with name "export_guest.xlsx" is downloaded

    Scenario: 7.12 Validate user can download entry ticket
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest@gmail.com'
        And I click on Download Entry Ticket item where guest email 'leotest@gmail.com'
        Then I should see downloaded file with name "ticket.pdf" is downloaded
    @skip
    Scenario: 7.13 Validate user can download invitation
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button and download invitation item where guest email 'leotest@gmail.com'
        # When I click on action button where guest email 'leotest@gmail.com'
        # And I click on Download invitation item where guest email 'leotest@gmail.com'
        Then I should see downloaded file with name "Invitation_eventwise_wiss.pdf" is downloaded

    Scenario: 7.17 Validate the user can unselect to receive email notifications if their guest registers, unregistered, or declines an invitation
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And The Received email notifications checkbox is checked
        When I uncheck The Received email notifications checkbox
        And The Received email notifications checkbox is unchecked

    Scenario:7.25 Validate user can view the list of available session
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        Then I should see a list of session is visible on session table with below information
            | session   |
            | Cypress   |
            | EventWise |
            | DetailTab |
            | Session   |

    Scenario: 7.26 Validate user can view the session timetable
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on sessions item on left sidebar menu
        Then I will be navigated to the page with url contains 'sessions'
        When I click on Timetable Tab on session section
        And A session with name 'DetailTab' is visibile

    Scenario: 7.23 Validate user can access minisite
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'leotest@gmail.com'
        Then I will be navigated to the page with url contains 'subscribe'