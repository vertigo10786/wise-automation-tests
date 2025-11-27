Feature: Validate Event List
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 3.2, 3.3, 3.6, 3.7, 3.8, 3.9, 3.10, 3.11 Validate Events List
        #3.2,3.8 Validate that the future event displays in Current/Future
        When I click on event button on the right menu
        Then I see a current event is displayed on Curent Feature Tab with following field
            | eventName       | type  | group   |
            | Eventwise Event | Forum | Group A |
        #3.3 Validate that the future event displays in Current/Future
        When I click on Finished Tab
        Then I should see an old event name is displayed with following field
            | eventName     | type  | group   |
            | Cypress Event | Forum | Group A |
        #3.10  Validate that it is possible to duplicate an old event
        When I click on Duplicate button where event name 'Cypress Event'
        Then I will be navigated to the page with url contains 'event'
        When I click on Finished Tab
        Then I should see a new event is create with name '[Copy] Cypress Event'
        #3.9 Validate that it is possible to edit an old event
        When I click on edit button where event name '[Copy] Cypress Event'
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I input 'Finished Event' on name input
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
        And I see a new event with name "Finished Event" is created

        When I click on event button on the right menu
        And I click on Finished Tab
        Then The new event with name 'Finished Event' is displayed in the Event table
        #3.13 Validate that it is possible to delete an old event (version -1)
        When I click on Delete button where event name 'Finished Event'
        And I click on the Confirm button on window popup
        When I click on event button on the right menu
        And I click on Finished Tab
        And The event with name 'Finished Event' is no longer displayed in the event table

    Scenario: 3.4, 3.5 - Validate Admin User Company can able to create categoris
        When I click on Configarution button on the right menu
        And I click on categories button on left menu sidebar
        Then I will be navigated to the page with url contains 'categories'
        When I click on Create a new category button on Categories section
        And I input on category form with following field
            | name                    | description           |
            | Cypress Automation Test | Eventwise Application |
        And I click on create a new category button on create category form
        Then I should see a category name "Cypress Automation Test" is created on categories Table

    Scenario: 3.14 Validate the Group column is displayed on the event list
        When I click on event button on the right menu
        Then I should see the Group Column is displayed on the event list