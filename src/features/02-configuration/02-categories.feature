Feature: 2.6, 2.7, 2.8: Validate user can able to Add, Edit, Delete categories
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: Validate user can able to Add, Edit, Delete categories
        #2.12 Add categories
        When I click on Configarution button on the right menu
        And I click on categories button on left menu sidebar
        Then I will be navigated to the page with url contains 'categories'
        When I click on Create a new category button on Categories section
        And I input on category form with following field
            | name                    | description           |
            | Cypress Automation Test | Eventwise Application |
        And I click on create a new category button on create category form
        Then I should see a category name "Cypress Automation Test" is created on categories Table
        When I click on Create a new category button on Categories section
        And I input on category form with following field
            | name            | description           |
            | AdminCategories | Eventwise Application |
        And I click on create a new category button on create category form
        Then I should see a category name "AdminCategories" is created on categories Table
        When I click on Create a new category button on Categories section
        And I input on category form with following field
            | name | description           |
            | Wise | Eventwise Application |
        And I click on create a new category button on create category form
        Then I should see a category name "AdminCategories" is created on categories Table
        #2.13 Edit categories
        When I click on Edit Button where category name "Cypress Automation Test"
        And I input on category form with following field
            | name                      | description           |
            | Eventwise Automation Test | Eventwise Application |
        And I click on Update button on Edit Category form
        Then I should see category name "Cypress Automation Test" is changed to "Eventwise Automation Test"
        #2.14 Delete categories
        When I click on Delete Button where category name "Eventwise Automation Test"
        And I click on the Confirm button on window popup
        Then I should see category name "Eventwise Automation Test" is deleted from categories table