Feature: validate Budget feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 2.71 -Verify that the user can set the annual budget for each group
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        Then I will be navigated to the page with url contains 'groups'
        When I click on Create a new group button
        And I input on group input with following field
            | name  | description | budget |
            | Admin | Budget      | 5      |
        And I click on Create a new group button on group create page
        Then I should see a new group is created with folowing field
            | name  | description | setAnnualBudget |
            | Admin | Budget      | 5               |

    Scenario: 2.72 - Verify that the user can edit the annual budget for each group
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        Then I will be navigated to the page with url contains 'groups'
        When I click on Edit button where group name 'Admin'
        And I input on group input with following field
            | name   | description | budget |
            | Budget | Budget      | 8      |
        And I click on Update button on group edit page
        Then I should see a new group is created with folowing field
            | name   | description | setAnnualBudget |
            | Budget | Budget      | 8,00            |

    Scenario: 2.73 - Verify the user can create/edit group without inputting the budget
        When I click on Configarution button on the right menu
        And I click on group button on left menu sidebar
        Then I will be navigated to the page with url contains 'groups'
        When I click on Create a new group button
        And I input on group input with following field
            | name     | description | budget |
            | NoBudget | NoBudget    |        |
        And I click on Create a new group button on group create page
        Then I should see a new group is created with folowing field
            | name     | description | setAnnualBudget |
            | NoBudget | NoBudget    | 0,00            |
        When I click on Edit button where group name 'NoBudget'
        And I input on group input with following field
            | name          | description   | budget |
            | GroupNoBudget | GroupNoBudget |        |
        And I click on Update button on group edit page
        Then I should see a new group is created with folowing field
            | name          | description   | setAnnualBudget |
            | GroupNoBudget | GroupNoBudget | 0,00            |

    Scenario: 2.74 - Verify that the user can see the total budget for each event group in the budget section of the company configuration
        When I click on Configarution button on the right menu
        And I click on budget button on left menu sidebar
        Then I will be navigated to the page with url contains 'budget'
        And I can see the total budget for each event group in the budget section of the company configuration with below field
            | budgetSection |
            | Budget (CHF)  |
            | Actual (CHF)  |
            | Balance (CHF) |

    Scenario: 2.76 - Verify that the user can export the detailed annual budget per group to Excel
        When I click on Configarution button on the right menu
        And I click on budget button on left menu sidebar
        Then I will be navigated to the page with url contains 'budget'
        When I click on Export to Excel button
        Then I should see downloaded file with name "budget.xlsx" is downloaded