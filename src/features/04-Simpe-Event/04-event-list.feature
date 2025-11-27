Feature: Validate Event List
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 5.1, 5.2, 5.3, 5.4, 5.5 - Validate Event List
        When I click on event button on the right menu
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
            | Simple Event    | Forum | Group A |
        When I click on Duplicate button where event name 'Eventwise Event'
        Then I should see a new event is create with name '[Copy] Eventwise Event'
        When I click on edit button where event name '[Copy] Eventwise Event'
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I input 'Edit Event' on name input
        And I click on Next Step Button
        Then I navigate to Guest Form
        When I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Edit Event" is created
        When I click on event button on the right menu
        And I click on Open button where event name "Edit Event" on event list
        Then I will be navigated to the page with url contains 'event'
        When I click on event button on the right menu
        And I click on Delete button where event name 'Edit Event'
        And I click on the Confirm button on window popup
        Then The event with name 'Edit Event' is no longer displayed in the event table

    Scenario: 3.4 Validate the filter work as expected with group
        When I click on event button on the right menu
        And I click on Filter by group Button
        Then The list of group is displayed with below information
            | groupName |
            | wiseGroup |
            | Group A   |
            | Group B   |
            | Budget    |
            | Approval  |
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

    Scenario: 3.5 Validate the filter work as expected with categories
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

    Scenario: 3.6 Validate that the user can filter using a combination of groups and categories
        When I click on event button on the right menu
        And I click on Filter by group Button
        And I check on checkbox where group name 'Group A'
        And I click on Filter by category Button
        When I check on checkbox where category name 'AdminCategories'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
            | Simple Event    | Forum | Group A |
        When I uncheck on checkbox where group name 'Group A'
        When I check on checkbox where group name 'Group B'
        When I uncheck on checkbox where category name 'AdminCategories'
        When I check on checkbox where category name 'Wise'
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName               | type  | group   |
            | Event A - No Nominative | Forum | Group B |
