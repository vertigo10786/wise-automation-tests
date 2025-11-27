Feature: Validate guest detail
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 6.5, 6.36, 6.37, 6.38, 6.39,6.40 - Validate import guest list
        Then I should see the Guest button on the top menu
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I upload company guest file 'cypress/fixture/guest-company.xlsx'
        Then I should see no list is selected
        When I drag firstname field to firstname collumn
        And I drag lastname field to lastname collumn
        And I drag email field to E-Mail Address collumn
        And I drag company field to company collumn
        And I drag language field to language collumn
        And I drag advisor field to advisor collumn
        And I click on Confirm the importation button
        Then 'Please select a list' the warning message is displayed
        When I click on the input where guest list name 'Default'
        And I click on Confirm the importation button
        Then I should see a company guest list is imported with following informartion
            | firstName | lastName | company | emailAddress             | language |
            | company   | guest    | 1       | guestcompany+4@gmail.com | en       |
            | Company   | Guest    | 1       | guestcompany+3@gmail.com | en       |
            | Guest     | Company  | 2       | guestcompany+1@gmail.com | en       |
            | guest     | company  | 1       | guestcompany+2@gmail.com | en       |
        And The list is sorted by alphabetical order by name
        When I click on Guest list item on left sidebar
        Then I should see the guest list name 'Default' have number of guest value is '4'

    Scenario: A4.27, A4.28 - Validate information tab is displayed on guest detail and guest company level
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest@gmail.com'
        And I click on edit guest button where guest email 'leotest@gmail.com'
        Then I will be navigated to the page with url contains 'edit'
        And I should see Information Tab, Events Tab and Emails Tab is visible
        And I should see on firtname input, lastname input, company input, email input displayed on information Tab
        And The invited Checkbox, check in checkbox is visible
        And The language dropdown is display with below option
            | option |
            | -      |
            | FR     |
            | EN     |
            | DE     |
        When I click on Guest Button on menu item
        And I click on action button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on edit guest button where guest email 'guestcompany+1@gmail.com' on Guest company table
        Then I will be navigated to the page with url contains 'edit'
        And I should see the information Tab displayed with Firtname input, Lastname input, Company input, Email input
        And The language dropdown is displayed with below option
            | option |
            | -      |
            | FR     |
            | EN     |
            | DE     |

    Scenario: A4.29, A4.30, A4.33, A4.34 - Validate emails tab and events tab is displayed on guest detail and guest company level
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest@gmail.com'
        And I click on edit guest button where guest email 'leotest@gmail.com'
        Then I will be navigated to the page with url contains 'edit'
        When I click on Emails Tab
        Then I should see name Input, Sent At field is visibile
        And I should see status dropdown displayed with below option
            | option  |
            | -       |
            | Sent    |
            | Clicked |
            | Opened  |
        When I click on Events Tab
        Then I should see a message “This guest exists only in this event” is displayed
        When I click on Guest Button on menu item
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guestcompany+1@gmail.com' on Guest company table
        And I click on edit guest button where guest email 'guestcompany+1@gmail.com' on Guest company table
        Then I will be navigated to the page with url contains 'edit'
        When I click on Events Tab on Company Guest section
        Then I should see the Event Participation table is displayed