
Feature: Validate Event waiting List: Admin - Automatic - Approval Workflow - Advance - Nominative
        Background: Access to EventWise app
                Given I visit Eventwise website
                And I login with a property admin account 'adminCompany@cypress.eventwise'

        Scenario: Validate Admin User Company can able to create event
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
                        | name                                                         | description  | address        | startDate | startTime | endDate | endTime |
                        | Admin - Automatic - Approval Workflow - Advance - Nominative | Waiting List | Han Thuyen, DN | 4         | 8         | 15      | 10      |
                And I select 'Forum' on Type dropdown
                And I select 'AdminCategories' on categories dropdown
                And I select 'Group A' group
                And I click on Next Step Button
                Then I navigate to Guest Form
                When I input '5' on Nunber of Place Input
                And I input '3' on Max companions per guest input
                And I check on Enabe support of nominative companions checkbox
                And I check on Allow guests to modify their registration checkbox
                And I check on Workflow Approval checkbox
                And I check on Notification Manager checkbox
                And I click on next step button on guest and companions form
                Then I navigate to Minisite Form
                When I active Advance mode
                And I click on Next button on Minisite form
                Then I navigate to Option Form
                When I input on contact information form with below field
                        | firstName | lastName        | email                       |
                        | Eventwise | Automation Test | eventwisetest@eventwise.com |
                And I click on the Next button on contact information form
                Then I navigate to Summary Form
                When I click on create new event Button
                Then I will be navigated to the page with url contains 'event'
                And I see a new event with name "Admin - Automatic - Approval Workflow - Advance - Nominative" is created

                When I click on Advanced mini-wedsite on left sidebar menu
                And I click on the button Create a minisite
                Then I will be navigated to the page with url contains 'create'
                When I input 'Admin - Automatic - Approval Workflow - Advance - Nominative' on Title input
                And I input 'approval-workflow02' on Access Url input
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
                And I drag manager field to manager collumn
                And I drag main_guest field to main guest collumn
                And I click on Confirm the importation button
                Then I will be navigated to the page with url contains 'guest'

        Scenario: Validate register guest
                When I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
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
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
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
                When I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+3@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                When I click on Plus button
                And I input on companion field with below information
                        | firstName   | lastName | email                          | company |
                        | waitingList | Test     | waitinglist2@cypress.eventwise | OWT     |
                And I click on validate button on register form
                Then I should see a complete message is displayed

                When I visit Eventwise website
                When I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+4@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+4@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                And I click on validate button on register form
                Then I should see a complete message is displayed

                When I visit Eventwise website
                When I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+5@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+5@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                And I click on validate button on register form
                Then I should see a complete message is displayed

                When I visit Eventwise website
                And I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+6@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+6@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                And I click on validate button on register form
                Then I should see a complete message is displayed

                When I visit Eventwise website
                And I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Workflow Approval item in left sidebar menu
                Then I will be navigated to the page with url contains 'workflow_approval'
                When I click on Approval button where guest with email 'waitngList+1@cypress.eventwise'
                Then I should see a the guest with email 'waitngList+1@cypress.eventwise' is not exist on the approval workflow list
                When I click on Approval button where guest with email 'waitngList+3@cypress.eventwise'
                Then I should see a the guest with email 'waitngList+3@cypress.eventwise' is not exist on the approval workflow list
                When I click on Declined button where guest with email 'waitngList+2@cypress.eventwise'
                And I click on Declined button on warning modal where email 'waitngList+2@cypress.eventwise'
                Then I should see a the guest with email 'waitngList+2@cypress.eventwise' is not exist on the approval workflow list
                And I click on Approved All button
                Then I should see a the guest with email 'waitngList+4@cypress.eventwise' is not exist on the approval workflow list
                And 'The guests limit has been reached for this event' Message is displayed

                And I click on event button on the right menu
                And I click on edit button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative"
                And I select Onsite event type
                And I click on next button on type of event form
                Then I navigate to General Form
                And I click on Next Step Button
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
                And I click on Workflow Approval item in left sidebar menu
                When I click Approval All to waitinglist button
                Then 'The approval process is complete' Message is displayed

                When I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                Then I should see the Subscribed checkbox is checked where guest email 'waitngList+1@cypress.eventwise'
                And I should see the Subscribed checkbox is checked where guest email 'waitngList+3@cypress.eventwise'
                And I should see the Declined checkbox is checked where guest email 'waitngList+2@cypress.eventwise'
                And I should see the Subscribed checkbox is checked where guest email 'waitngList+4@cypress.eventwise'
                And I should see the waiting list checkbox where guest email 'waitngList+5@cypress.eventwise' is checked and have value '1'
                And I should see the waiting list checkbox where guest email 'waitngList+6@cypress.eventwise' is checked and have value '2'
                And The waitinglist checkbox where guest email 'waitngList+5@cypress.eventwise' is disabled
                And The waitinglist checkbox where guest email 'waitngList+6@cypress.eventwise' is disabled
                When I click on event button on the right menu
                And I click on edit button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative"
                And I select Onsite event type
                And I click on next button on type of event form
                Then I navigate to General Form
                And I click on Next Step Button
                Then I navigate to Guest Form
                And I should see the waiting list checkbox is disabled

                #Validate The Active The Waitinglist checkbox in session form
                When I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on sessions item on left sidebar menu
                And I click on Add Sessions button
                Then The active waitinglist checkbox on session form is not exist

        Scenario: Validate modify/delete guest
                When I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+1@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+1@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                When I click on Plus button
                And I click on second companion button
                And I input on second companion field wit below information
                        | firstName   | lastName | email                           | company |
                        | waitingList | Test     | waitinglist01@cypress.eventwise | OWT     |
                And I click on validate button on register form
                And 'The guest limit has been reached' Message is displayed

                When I visit Eventwise website
                When I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+4@cypress.eventwise'
                And I click on delete button on Guest Action menu where guest email 'waitngList+4@cypress.eventwise'
                Then The Guest with email 'waitngList+4@cypress.eventwise' not exist on guest table

                When I click on action button where guest email 'waitngList+3@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                When I click on Plus button
                And I click on second companion button
                And I input on second companion field wit below information
                        | firstName   | lastName | email                           | company |
                        | waitingList | Test     | waitinglist01@cypress.eventwise | OWT     |
                And I click on validate button on register form
                Then 'Your participation has already been registered, to modify it please use your personal access link' Message is displayed

                When I visit Eventwise website
                When I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+3@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                When I click on Plus button
                And I click on second companion button
                And I input on second companion field wit below information
                        | firstName   | lastName | email                           | company |
                        | waitingList | Test     | waitinglist01@cypress.eventwise | OWT     |
                And I click on Plus button
                And I click on third companion button
                And I input on third companion field wit below information
                        | firstName   | lastName | email                           | company |
                        | waitingList | Test     | waitinglist01@cypress.eventwise | OWT     |
                And I click on validate button on register form
                Then 'The guest limit has been reached' Message is displayed

        Scenario: Modify Declined guest
                And I click on event button on the right menu
                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Workflow Approval item in left sidebar menu
                When I click on Approval button where guest with email 'waitngList+5@cypress.eventwise'
                Then I should see a the guest with email 'waitngList+5@cypress.eventwise' is not exist on the approval workflow list

                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                Then I should see the Subscribed checkbox is checked where guest email 'waitngList+5@cypress.eventwise'
                When I check on declined checkbox where guest email 'waitngList+5@cypress.eventwise'
                And I click on confirm button on confirm modal
                Then I should see the Declined checkbox is checked where guest email 'waitngList+5@cypress.eventwise'

                When I click on action button where guest email 'waitngList+3@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                When I click on Plus button
                And I click on second companion button
                And I input on second companion field wit below information
                        | firstName   | lastName | email                           | company |
                        | waitingList | Test     | waitinglist03@cypress.eventwise | OWT     |
                And I click on validate button on register form
                Then 'Your participation has already been registered, to modify it please use your personal access link' Message is displayed
                When I visit Eventwise website

                And I click on Open button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative" on event list
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                When I click on action button where guest email 'waitngList+3@cypress.eventwise'
                And I click on access subcribe form button on Guest Action menu where guest email 'waitngList+3@cypress.eventwise'
                Then I will be navigated to the page with url contains 'subscribe'
                And I click on Plus button
                And I click on second companion button
                And I input on second companion field wit below information
                        | firstName   | lastName | email                           | company |
                        | waitingList | Test     | waitinglist01@cypress.eventwise | OWT     |
                And I click on Plus button
                And I click on third companion button
                And I input on third companion field wit below information
                        | firstName   | lastName | email                           | company |
                        | waitingList | Test     | waitinglist01@cypress.eventwise | OWT     |
                And I click on validate button on register form
                Then 'The guest limit has been reached' Message is displayed

        Scenario:  Validate Descrease/Inscrease the number of place
                When I click on event button on the right menu
                And I click on edit button where event name "Admin - Automatic - Approval Workflow - Advance - Nominative"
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
                When I click on Workflow Approval item in left sidebar menu
                Then I will be navigated to the page with url contains 'workflow_approval'
                When I click on Approval button where guest with email 'waitngList+6@cypress.eventwise'
                And I click on Guest and Companions item on left sidebar menu
                Then I will be navigated to the page with url contains 'guest'
                Then I should see the Subscribed checkbox is checked where guest email 'waitngList+6@cypress.eventwise'