Feature: Verify event waiting list: Advance - Nominative
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'

    Scenario: Validate Admin User Company can able to create simple event
        When I click on event button on the right menu
        And I click on Add Event button
        Then I will be navigated to the page with url contains 'create'
        When I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I check "de" language checkbox
        And I check "en" language checkbox
        And I check "it" language checkbox
        And I input on the fields of General information with below information
            | name                                                    | description  | address        | startDate | startTime | endDate | endTime |
            | Manager - Automatic - Advance - Nominative - Online Pay | Waiting List | Han Thuyen, DN | 1         | 8         | 5       | 10      |
        And I select 'Forum' on Type dropdown
        When I select 'Group A' group
        And I click on Next Step Button
        Then I navigate to Guest Form
        When I input '5' on Nunber of Place Input
        And I input '3' on Max companions per guest input
        And I check on Enabe support of nominative companions checkbox
        And I check on Allow guests to modify their registration checkbox
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I active Advance mode
        And I check on paid ticket checkbox
        And I click on Online input
        And I input '10' on Ticket Price input
        And I choose 'EUR' on Curreny dropdown
        And I input 'Eventwise' on Company Input
        And I input 'Han Thuyen, DN' on postal address
        And I click on Next button on Minisite form
        Then I navigate to Option Form
        When I input on contact information form with below field
            | firstName | lastName        | email                       |
            | Eventwise | Automation Test | eventwisetest@eventwise.com |
        And I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Manager - Automatic - Advance - Nominative - Online Pay" is created
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on the button Create a minisite
        Then I will be navigated to the page with url contains 'create'
        When I input 'Manager - Automatic - Advance - Nominative - Online Pay' on Title input
        And I input 'onlinepayment006' on Access Url input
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
        When I click on Edit Setting Button on subscribe form
        And I check on alow Modification of standard fields checkbox
        And I input 'The guest limit has been reached' on Message - Event fully booked input
        And I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on import button
        And I upload file 'cypress/fixture/GuestManagerCompanion.xlsx'
        Then I will be navigated to the page with url contains 'guest'
        When I drag firstname field to firstname collumn
        And I drag lastname field to lastname collumn
        And I drag email field to E-Mail Address collumn
        And I drag language field to language collumn
        And I drag company field to company collumn
        And I click on Confirm the importation button
        Then I will be navigated to the page with url contains 'guest'

    Scenario: Register Guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+1@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist1@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then I will be navigated to the page with url contains 'tripe.com'
        When I input on checkput stripe page fields with below information
            | email                           | cardInformation  | expiredDate | cardCvc | billingName |
            | stripepayment@cypress.eventwise | 4242424242424242 | 0444        | 123     | Leo Tran    |
        And I click on Pay button
        Then I will be navigated to the page with url contains 'eventdemo.ch'
        And I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then I will be navigated to the page with url contains 'tripe.com'
        When I input on checkput stripe page fields with below information
            | email                           | cardInformation  | expiredDate | cardCvc | billingName |
            | stripepayment@cypress.eventwise | 4242424242424242 | 0444        | 123     | Leo Tran    |
        And I click on Pay button
        Then I will be navigated to the page with url contains 'eventdemo.ch'
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist3@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on validate button on register form
        Then I will be navigated to the page with url contains 'tripe.com'
        When I input on checkput stripe page fields with below information
            | email                           | cardInformation  | expiredDate | cardCvc | billingName |
            | stripepayment@cypress.eventwise | 4242424242424242 | 0444        | 123     | Leo Tran    |
        And I click on Pay button
        Then I will be navigated to the page with url contains 'eventdemo.ch'
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+4@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+4@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        And 'The guest limit has been reached' The Limit reached alert is visible
        And The Validate Button is disabled
        When I visit Eventwise website
        And I click on edit button where event name "Manager - Automatic - Advance - Nominative - Online Pay"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        When I check on Acitve the waiting list checkbox
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+4@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+4@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist4@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'Registration on the waiting list' notification message is visible

        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+1@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist1@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+2@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where companion email 'waitinglist2@cypress.eventwise'
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+3@cypress.eventwise'
        And I should see the waiting list checkbox where guest email 'waitngList+4@cypress.eventwise' and companion email 'waitinglist4@cypress.eventwise' is checked and have value '1'
        And The waitinglist checkbox where guest email 'waitngList+4@cypress.eventwise' is disabled

        When I click on event button on the right menu
        And I click on edit button where event name "Manager - Automatic - Advance - Nominative - Online Pay"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        And I should see the waiting list checkbox is disabled

    Scenario: Modify/Delete Guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                           | company |
            | waitingList | Test     | waitinglist11@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+1@cypress.eventwise'
        And I click on delete button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
        Then The Guest with email 'waitngList+1@cypress.eventwise' not exist on guest table
        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                           | company |
            | waitingList | Test     | waitinglist11@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then I will be navigated to the page with url contains 'tripe.com'
        When I input on checkput stripe page fields with below information
            | email                           | cardInformation  | expiredDate | cardCvc | billingName |
            | stripepayment@cypress.eventwise | 4242424242424242 | 0444        | 123     | Leo Tran    |
        And I click on Pay button
        Then I will be navigated to the page with url contains 'eventdemo.ch'
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                           | company |
            | waitingList | Test     | waitinglist02@cypress.eventwise | OWT     |
        And I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                            | company |
            | waitingList | Test     | waitinglist+02@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed

    Scenario: Unsubscribe/Declined Guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        # Then I will be navigated to the page with url contains 'guest'
        # And The subscribe checkbox is disabled where below guest email
        #   | guestEmail                     | companionEmail                  |
        #   | waitngList+2@cypress.eventwise | waitinglist2@cypress.eventwise  |
        #   | waitngList+3@cypress.eventwise | waitinglist11@cypress.eventwise |
        When I click on action button where guest email 'waitngList+6@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on validate button on register form
        Then I will be navigated to the page with url contains 'tripe.com'
        When I input on checkput stripe page fields with below information
            | email                           | cardInformation  | expiredDate | cardCvc | billingName |
            | stripepayment@cypress.eventwise | 4242424242424242 | 0444        | 123     | Leo Tran    |
        And I click on Pay button
        Then I will be navigated to the page with url contains 'eventdemo.ch'
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        # Then I will be navigated to the page with url contains 'guest'
        When I check on declined checkbox where guest email 'waitngList+2@cypress.eventwise'
        And I click on confirm button on confirm modal
        Then I should see the Declined checkbox is checked where guest email 'waitngList+2@cypress.eventwise'
        When I click on action button where guest email 'waitngList+6@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist4@cypress.eventwise | OWT     |
        When I click on validate button on register form
        Then I will be navigated to the page with url contains 'tripe.com'
        When I input on checkput stripe page fields with below information
            | email                           | cardInformation  | expiredDate | cardCvc | billingName |
            | stripepayment@cypress.eventwise | 4242424242424242 | 0444        | 123     | Leo Tran    |
        And I click on Pay button
        Then I will be navigated to the page with url contains 'eventdemo.ch'
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+6@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                           | company |
            | waitingList | Test     | waitinglist02@cypress.eventwise | OWT     |
        And I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                            | company |
            | waitingList | Test     | waitinglist+02@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+6@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                           | company |
            | waitingList | Test     | waitinglist02@cypress.eventwise | OWT     |
        When I click on validate button on register form
        Then I will be navigated to the page with url contains 'tripe.com'
        When I input on checkput stripe page fields with below information
            | email                           | cardInformation  | expiredDate | cardCvc | billingName |
            | stripepayment@cypress.eventwise | 4242424242424242 | 0444        | 123     | Leo Tran    |
        And I click on Pay button
        Then I will be navigated to the page with url contains 'eventdemo.ch'
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager - Automatic - Advance - Nominative - Online Pay" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+6@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                            | company |
            | waitingList | Test     | waitinglist+02@cypress.eventwise | OWT     |
        When I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed

    Scenario: Validate Descrease/Inscrease the number of place
        When I click on event button on the right menu
        And I click on edit button where event name "Manager - Automatic - Advance - Nominative - Online Pay"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        When I input '3' on Nunber of Place Input
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then 'The number of places needs to be greater than or equal to the number being subscribed' Message is displayed
