Feature: Validate user can able to create ONSITE event
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: Validate Admin User Company can able to create ONSITE event
        When I click on event button on the right menu
        And I click on Add Event button
        Then I will be navigated to the page with url contains 'create'
        And I should see the event types is displayed on event type form
        When I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I check "de" language checkbox
        And I check "en" language checkbox
        And I check "it" language checkbox
        And I input on the fields of General information with below information
            | name                    | description             | address        | startDate | startTime | endDate | endTime |
            | Event A - No Nominative | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
        And I select 'Forum' on Type dropdown
        When I select 'Wise' on categories dropdown
        And I select 'Group A' group
        And I check on Event Public checkbox
        And I click on Next Step Button
        Then I navigate to Guest Form
        And I input '5' on Nunber of Place Input
        And I input '3' on Max companions per guest input
        And I check on Allow guests to modify their registration checkbox
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        And I should see Paid Ticket checkbox is enabled
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I input on contact information form with below field
            | firstName | lastName        | email                       |
            | Eventwise | Automation Test | eventwisetest@eventwise.com |
        And I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Event A - No Nominative" is created
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on the button Create a minisite
        Then I will be navigated to the page with url contains 'create'
        When I input 'Accompanying person support deactivated Event' on Title input
        And I input 'deactivated-event' on Access Url input
        And I select "Arial" on font dropdown
        And I click on Create button
        And I click on Add Page button
        And I choose 'en' option on page language dropdown
        Then I will be navigated to the page with url contains 'create'
        When I input 'SubscribeEn' on Name input
        And I choose 'Subscribe form' on page content type dropdown
        And I click on save button
        Then I should see 'Page successfully created.' note is displayed
        When I click on Subcribe Form item on left menu sidebar
        Then I will be navigated to the page with url contains 'subscribeForm/edit'
        When I check on I acknowledge checkbox
        And I click on confirm button on confirm modal
        And I click on Edit Setting Button on subscribe form
        And I check on alow Modification of standard fields checkbox
        And I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed