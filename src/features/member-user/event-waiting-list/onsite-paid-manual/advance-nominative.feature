Feature: Validate event waitinglist: Manual payment - Simple - Nominative
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a member account 'memberuser1@cypress.eventwise'

    Scenario: Verify Create event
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
            | name                                                                   | description  | address        | startDate | startTime | endDate | endTime |
            | Manager Test - Automatic - Approval Workflow - Advance - No Nominative | Waiting List | Han Thuyen, DN | 1         | 8         | 5       | 10      |
        And I select 'Forum' on Type dropdown
        And I select 'AdminCategories' on categories dropdown
        And I select 'Group A' group
        And I check on Event Public checkbox
        And I click on Next Step Button
        Then I navigate to Guest Form
        And I should see required field visibile
        When I input '5' on Nunber of Place Input
        And I input '3' on Max companions per guest input
        And I check on Acitve the waiting list checkbox
        And I click the 'Manual' Button on the toogle
        And I check on Enabe support of nominative companions checkbox
        And I check on Allow guests to modify their registration checkbox
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        When I active Advance mode
        And I check on paid ticket checkbox
        And I click on Manual by invoice input
        And I input on Invoice Address section with following field
            | companyName | address    | postalCode | ibanNumber            |
            | EventWise   | Han Thuyen | 550000     | CH4431999123000889012 |
        And I choose country is 'Fr-France'
        And I input '10' on Ticket Price input
        And I choose 'USD' on Curreny dropdown
        And I click on Next button on Minisite form
        Then I navigate to Option Form
        When I input on contact information form with below field
            | firstName | lastName        | email                       |
            | Eventwise | Automation Test | eventwisetest@eventwise.com |
        And I click on the Next button on contact information form
        Then I navigate to Summary Form
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" is created

        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on the button Create a minisite
        Then I will be navigated to the page with url contains 'create'
        When I input 'paidmanual004' on Title input
        And I input 'paidmanual004' on Access Url input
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

    Scenario: Validate register guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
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
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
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
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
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
        Then 'Registration on the waiting list' notification message is visible

        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+4@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+4@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on validate button on register form
        Then I should see a complete message is displayed

        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+5@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+5@cypress.eventwise'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist5@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'Registration on the waiting list' notification message is visible
        When I visit Eventwise website
        And I click on edit button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative"
        And I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I click on Next Step Button
        Then I navigate to Guest Form
        And I should see the waiting list checkbox is disabled

    Scenario: Validate modify guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+1@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist1@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+4@cypress.eventwise'
        And I click on delete button on Guest Action menu where guest email 'waitngList+4@cypress.eventwise'
        Then The Guest with email 'waitngList+4@cypress.eventwise' not exist on guest table
        When I click on action button where guest email 'waitngList+1@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist1@cypress.eventwise | OWT     |
        And I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist1@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+1@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist1@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then I should see a complete message is displayed

    Scenario: Validate unsubscribe/Declined guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And The subscribe checkbox is disabled where guest email
            | guestEmail                     |
            | waitngList+1@cypress.eventwise |
            | waitngList+2@cypress.eventwise |

        When I check on declined checkbox where guest email 'waitngList+1@cypress.eventwise'
        And I click on confirm button on confirm modal
        Then I should see the Declined checkbox is checked where guest email 'waitngList+1@cypress.eventwise'
        When I check on subscribe checkbox where guest email 'waitngList+3@cypress.eventwise'
        And I click on confirm button on confirm modal
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+3@cypress.eventwise'

        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed

        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then I should see a complete message is displayed

        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed

    Scenario: Validate Delete guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+2@cypress.eventwise'
        And I click on delete button on Guest Action menu where guest email 'waitngList+2@cypress.eventwise'
        Then The Guest with email 'waitngList+2@cypress.eventwise' not exist on guest table
        When I check on subscribe checkbox where guest email 'waitngList+5@cypress.eventwise'
        And I click on confirm button on confirm modal
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+5@cypress.eventwise'

        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed

        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on second companion button
        And I input on second companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then I should see a complete message is displayed

        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+3@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I click on third companion button
        And I input on third companion field wit below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'The guest limit has been reached' Message is displayed

    Scenario: Validate Descrease/Inscrease the number of place
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'waitngList+6@cypress.eventwise'
        And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
        Then I will be navigated to the page with url contains 'subscribe'
        When I click on Plus button
        And I input on companion field with below information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist6@cypress.eventwise | OWT     |
        And I click on validate button on register form
        Then 'Registration on the waiting list' notification message is visible
        When I visit Eventwise website
        And I click on Open button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the waiting list checkbox where guest email 'waitngList+6@cypress.eventwise' and companion email 'waitinglist6@cypress.eventwise' is checked and have value '1'
        When I click on event button on the right menu
        And I click on edit button where event name "Manager Test - Automatic - Approval Workflow - Advance - No Nominative"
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
        When I click on Back button
        Then I navigate to Option Form
        When I click on Back button
        Then I navigate to Minisite Form
        When I click on Back button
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
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I check on subscribe checkbox where guest email 'waitngList+6@cypress.eventwise'
        And I click on confirm button on confirm modal
        And I should see the Subscribed checkbox is checked where guest email 'waitngList+6@cypress.eventwise'