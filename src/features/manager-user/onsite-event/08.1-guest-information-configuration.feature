Feature: Validate user can able work with guest and companion
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Guest and Companions item on left sidebar menu

    Scenario: A4.55 Verify user can view all available sections
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the Default sections be displayed

    Scenario: A4.57 Verify user can hide or show a section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I click on the Eye Icon in the Status Section
        And I click on the back button on the Guest Config page
        Then I will be navigated to the page with url contains 'guest'
        Then The Status Section is hidden

        When I click on the Guest Information config button
        And I click on the Eye-slash Icon in the Status Section
        And I click on the back button on the Guest Config page
        Then I will be navigated to the page with url contains 'guest'
        Then The Status Section is shown

    Scenario: A4.58 Verify user can hide or show a field in a section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I click on the Eye Icon in the Guest List field under the Status Section
        And I click on the back button on the Guest Config page
        Then The Guest List field in the Status Section is hidden

        When I click on the Guest Information config button
        And I click on the Eye-slash Icon in the Guest List field under the Status Section
        And I click on the back button on the Guest Config page
        Then The Guest List field in the Status Section is shown

    Scenario: A4.59 Verify that the user cannot drag and drop disabled fields
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        And The disabled field on status Section cannot moved

    Scenario: A4.60 Verify that the user can drag and drop a field within the same section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I drag 'Radio' field to 'Dropdown' field on the Guest form section
        Then The drag 'Dropdown' field to 'Radio' field should be reordered successfully

    Scenario: A4.61 Verify that the user can drag and drop an field to another section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I drag 'Radio' field to Companion Form section
        Then The 'Radio' field should appear in the Companion form section

    Scenario:A.4.69 Verify that when an event is duplicated, and all fields are displayed without guest data
        When I click on event button on the right menu
        And I click on Duplicate button where event name 'Manager Onsite Event'
        Then I should see a new event is create with name '[Copy] Manager Onsite Event'
        When I click on Open button where event name '[Copy] Manager Onsite Event' on event list
        And I click on Guest and Companions item on left sidebar menu
        Then The Guest table is displayed without guest data. 'No guest to display' message is shown

    Scenario: A4.62 Verify that the user can drag and drop an entire section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I drag Status Section to Guest Accompanying Section
        Then The drag should be reordered successfully
        When I click on the back button on the Guest Config page
        Then The column position should be changed
        # A4.73 A4.74 A4.75 A4.76 - Verify that the drag-and-drop functionality works correctly for different language settings
        When I click on language button and choose 'fr' option
        Then The column position should be changed
        When I click on language button and choose 'de' option
        Then The column position should be changed
        When I click on language button and choose 'it' option
        Then The column position should be changed
        When I click on language button and choose 'en' option
        Then The column position should be changed

    Scenario: A4.63 Verify that the user cannot delete a section when the trash icon is disabled
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        And I should see the default Section can not delete

    Scenario: A4.64 Verify that the user can change the background color and text color for default sections
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I click on the Edit button on the Status Section
        And I select a yellow background color and red text color
        And I click on the update button on update section modal
        Then The color change has been applied on the Status Section

    Scenario: A4.65 Verify that the user can add a new section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I click on the Add Section button
        And I input 'newSection' on Label input
        And I click on the Add button on Create Section modal
        Then The new section 'newSection' is displayed in the guest list table

    Scenario: A4.66 Verify that the user can edit section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I click on the Edit button on the Status Section in the 'newsection' session
        And I input 'UpdateSection' on Label input
        And I select a yellow background color and red text color
        And I click on the update button on update section modal
        Then The color change has been applied on the Status Section

    Scenario: A4.67 Verify that the user can drag and drop a field to a new created section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I drag 'Radio' field to new create section
        Then The 'Radio' field should appear in the new section
        And I drag 'Dropdown' field to new create section
        Then The 'Dropdown' field should appear in the new section

    Scenario: A4.68 Verify that the user can hide/show a field in new created section
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        And I click on the Eye Icon in the 'Dropdown' field under the 'updatesection' Section
        And I click on the back button on the Guest Config page
        Then The 'Dropdown' field in the 'updatesection' Section is hidden
        When I click on the Guest Information config button
        And I click on the Eye-slash Icon in the 'Dropdown' field under the 'updatesection' Section
        And I click on the back button on the Guest Config page
        Then The 'Dropdown' field in the 'updatesection' Section is shown

    Scenario: A4.69 Verify that the user can drag and drop a field within the same section (new session)
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I drag 'Radio' field to 'Dropdown' field on the new section
        Then The drag 'Dropdown' field to 'Radio' field on the new section should be reordered successfully

    Scenario: A4.70 Verify that the user can delete the section (new session)
        When I click on the Guest Information config button
        Then I will be navigated to the page with url contains 'guest-information-config'
        When I click on the Delete in the 'updateSection' Section
        And I click on confirm delete button on delete session modal
        Then The 'updateSection' Section is removed

    Scenario: A4.76 Register guests and companions after rearranging the columns
        When I click Add New Guest Button
        And I input Guest information with below field
            | firstName | lastName  | company   | emailAddress        |
            | guestlist | guestlist | eventwise | guestlist@gmail.com |
        And I choose 'en' option on language dropdown
        And I click on Save Guest button
        Then I will be navigated to the page with url contains 'guest'
        Then The column position should be changed

    Scenario: A4.71 A4.77 A4.78 Verify that column positions remain the same after logging out and logging in
        When I click on Account item on right menu
        And I click on the Log out button
        And I login with a property admin account 'manageruser1@cypress.eventwise'
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then The column position should be changed
        #A4.78 Verify that column positions are the same for all users
        When I click on Account item on right menu
        And I click on the Log out button
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then The column position should be changed

        When I click on Account item on right menu
        And I click on the Log out button
        And I login with a property admin account 'memberuser1@cypress.eventwise'
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then The column position should be changed

        When I click on Account item on right menu
        And I click on the Log out button
        And I login with a property admin account 'advisor.test+01@cypress.eventwise'
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then The column position should be changed

    Scenario: A4.82 Verify the user can hide/show the section in guest list
        When I click on the toggle button in the status section
        Then The Status Section is hidden
        When I click on the plus button in the status section
        Then The Status Section is shown