Feature: Validate guest advisor
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 6.46 6.47 Validate import guest advisor
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I upload company guest file 'cypress/fixture/guest-company.xlsx'
        When I drag firstname field to firstname collumn
        And I drag lastname field to lastname collumn
        And I drag email field to E-Mail Address collumn
        And I drag company field to company collumn
        And I drag language field to language collumn
        And I drag advisor field to advisor collumn
        And I click on Confirm the importation button
        When I click on the input where guest list name 'Default'
        And I click on Confirm the importation button
        Then I should see a company guest list is imported with following informartion
            | firstName | lastName | company | emailAddress             | language |
            | company   | guest    | 1       | guestcompany+4@gmail.com | en       |
            | Company   | Guest    | 1       | guestcompany+3@gmail.com | en       |
            | Guest     | Company  | 2       | guestcompany+1@gmail.com | en       |
            | guest     | company  | 1       | guestcompany+2@gmail.com | en       |
        #6.49, 6.50 Verify only one advisor can be linked for one/many guests
        And The guest advisor email is linked to guest with below information
            | emailAddress             | advisorEmail    |
            | guestcompany+1@gmail.com | advisor.test+01 |
            | guestcompany+2@gmail.com | advisor.test+01 |
            | guestcompany+3@gmail.com | advisor.test+01 |
            | guestcompany+4@gmail.com | advisor.test+01 |

    Scenario: 6.51 Verify user can edit the guest to update guest advisor
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on edit guest button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on Guest Advisor dropdown
        And I uncheck on checkbox where email 'advisor.test+01@cypress.eventwise' on guest advisor table
        And I check on checkbox where email 'advisor.test+02@cypress.eventwise' on guest advisor table
        And I click on Save button on guest advisor modal
        And I click on Update button on information tab
        Then I will be navigated to the page with url contains 'guest'
        And The guest Advisor email 'advisor.test+02@cypress.eventwise' is linked to guest email 'guestcompany+1@gmail.com'

    Scenario: 6.52 Validate user can delete guest advisor
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on edit guest button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on Guest Advisor dropdown
        And I uncheck on checkbox where email 'advisor.test+02@cypress.eventwise' on guest advisor table
        And I click on Save button on guest advisor modal
        And I click on Update button on information tab
        Then I will be navigated to the page with url contains 'guest'
        And The guest advisor email 'advisor.test+02@cypress.eventwise' is removed where guest company email 'guestcompany+1@gmail.com'
        When I click on Delete All button
        And I click on Delete all guest in all events Button
        Then I should see All guests are removed

