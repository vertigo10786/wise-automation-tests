Feature: Validate company guest list
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: 6.26 - Validate create guest list
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on Guest list item on left sidebar
        Then I will be navigated to the page with url contains 'guest-lists'
        When I click on Add list button
        And I input 'GuestList' on guest name input
        And I click on create new list button
        Then I should see 'Guest list added!' note is displayed
        And A new guest list with name 'GuestList' is created
        When I click on Add list button
        And I input 'Eventwise' on guest name input
        And I click on create new list button
        Then I should see 'Guest list added!' note is displayed
        And A new guest list with name 'Eventwise' is created
        When I click on Add list button
        And I input 'GuestList' on guest name input
        And I click on create new list button
        Then 'The name has already been taken.' the warning message is displayed

    Scenario: 6.27 - Validate edit guest list
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on Guest list item on left sidebar
        Then I will be navigated to the page with url contains 'guest-lists'
        When I click on edit button where guest list name 'GuestList'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'ListUpdate' on guest name input
        And I click on create new list button
        Then I should see the guest list with name 'GuestList' have edit to 'ListUpdate' successful

    Scenario: 6.28 - Validate delete guest list
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on Guest list item on left sidebar
        Then I will be navigated to the page with url contains 'guest-lists'
        When I click on delete button where guest list name 'ListUpdate'
        Then I should see the guest list with name 'ListUpdate' is removed

    Scenario: 6.18, 6.19, 5.20, 6.21, 6.22, 6.35 - Validate tranfer list
        When I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on Transfer Guest button
        And I select guest list name 'Eventwise'
        And I click and select 'Default' on guest list dropdown
        And I type 'Company' on firstName input
        And I check on select guest input where guest name 'Company'
        And I check on select guest input where guest name 'company'
        And I click on Transfer button
        And I click on Yes button on warning modal
        Then I should see the Guest name 'Company' and 'company' belong to guest list name 'Eventwise'
        When I click on Guest list item on left sidebar
        And I click on delete button where guest list name 'Eventwise'
        Then 'You cannot delete a guest list containing guests, please transfer them in another list or delete them' the warning message is displayed
        And The guest list with name 'Eventwise' can not removed