Feature: Validate Event List
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'scanninguser1@cypress.eventwise'

    Scenario: 3.2, 3.3, 3.6, 3.7, 3.8, 3.9, 3.10, 3.11 Validate Events List
        When I click on event button on the right menu
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
            | Simple Event    | Forum | Group A |

    Scenario: 3.2, 3.3, 3.6, 3.7, 3.8, 3.9, 3.10, 3.11 Validate Events List
        When I click on event button on the right menu
        And I click on Finished Tab
        Then I should see an old event name is displayed with following field
            | eventName     | type  | group   |
            | Cypress Event | Forum | Group A |

    Scenario: Verify New Event is opened successfully and User can download entryticket
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on the Entry Ticket item on left sidebar menu
        Then I will be navigated to the page with url contains 'ticket'
        When I click on Download Ticket button
        And I choose 'en' option on page language dropdown
        Then I should see downloaded file with name "ticket.pdf" is downloaded

    Scenario: Validate the filter work as expected with group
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
        When I uncheck on checkbox where group name 'Group B'
        When I check on checkbox where group name 'Group A'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
            | Simple Event    | Forum | Group A |

    Scenario: Validate the filter work as expected with categories
        When I click on event button on the right menu
        And I click on Filter by category Button
        Then The list of categories is displayed with below information
            | categories      |
            | AdminCategories |
            | Wise            |

        When I check on checkbox where category name 'AdminCategories'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName               | type  | group   |
            | Event A - No Nominative | Forum | Group B |
            | Eventwise Event         | Forum | Group A |
        When I uncheck on checkbox where category name 'AdminCategories'
        When I check on checkbox where category name 'Wise'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName    | type  | group   |
            | Simple Event | Forum | Group A |

    Scenario: Validate that the user can filter using a combination of groups and categories
        When I click on event button on the right menu
        And I click on Filter by group Button
        And I check on checkbox where group name 'Group A'
        And I click on Filter by category Button
        When I check on checkbox where category name 'AdminCategories'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
        When I uncheck on checkbox where category name 'AdminCategories'
        When I check on checkbox where category name 'Wise'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName    | type  | group   |
            | Simple Event | Forum | Group A |