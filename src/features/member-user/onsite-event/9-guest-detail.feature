Feature: Validate guest detail
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a member account 'memberuser1@cypress.eventwise'
        And I click on Open button where event name "Member Onsite Event" on event list

    Scenario: A4.27, A4.28 - Validate information tab is displayed on guest detail and guest company level
        When I click on Guest and Companions item on left sidebar menu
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
        When I click on Guest and Companions item on left sidebar menu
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