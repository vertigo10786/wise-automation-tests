Feature: Validate event deadline
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'

    Scenario: A7.1 - Validate guest and companion are correctly registered
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company | emailAddress            | language |
            | Admin     | Test     | OWT     | leoautotest+1@gmail.com | en       |
            | Admin1    | Test     | OWT     | leoautotest+2@gmail.com | en       |
        And I should see Paid column and Paid Amount collumn are visible
        When I click on action button where guest email 'leoautotest+1@gmail.com'
        Then I should see the download Manual invoice Button is visible
        When I click on download manual invoice button where guest email 'leoautotest+1@gmail.com'
        Then I should see downloaded file with name "ticket.pdf" is downloaded

    Scenario: A7.22 - Validate add a subscription deadline in the event to past
        When I click on event button on the right menu
        And I click on edit button where event name "Manager Onsite Event"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I input subscription Dealine as '-3' day later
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
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on minisite page with name 'SubscribeEn'
        Then "It's not anymore possible to register" notification message is displayed

    Scenario: A7.23, A7.24 - Validate it is impossible to register because the deadline is passed
        When I click on event button on the right menu
        And I click on edit button where event name "Manager Onsite Event"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I input subscription Dealine as '1' day later
        And I input unsubscription Dealine as '2' day later
        And I click on Next Step Button
        Then I navigate to Guest Form
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        When I visit manager minisite page
        And I click on 'SubscribeEn' tab
        Then 'The guest limit has been reached for this event' The Limit reached alert is visible
        Given I visit Eventwise website
        When I click on event button on the right menu
        And I click on edit button where event name "Manager Onsite Event"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        When I input '7' on Nunber of Place Input
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        When I visit manager minisite page
        And I click on 'SubscribeEn' tab
        Then The Limit reached alert is not exist