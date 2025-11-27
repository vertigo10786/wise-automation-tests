Feature: Validate Banner Feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
        And I click on the Banner Item on menu item bar

    Scenario: 1.40 - Validate Banner field
        When I click on the Create Message Buttton
        Then I will be navigated to the page with url contains 'create'
        When I click on the Active Message Button
        Then 'The message en field is required.' Error mesage appread below English Language Input
        And 'The message fr field is required.' Error mesage appread below French Language Input
        And 'The message de field is required.' Error mesage appread below German Language Input
        And 'The message it field is required.' Error mesage appread below Italian Language Input
        And The start datetime field and the End datetime field are optional
        And Default background color is Blue and text color is white

    Scenario: 1.41 - Validate maximum number of character
        When I click on the Create Message Buttton
        Then I will be navigated to the page with url contains 'create'
        When I type 'character count exceeds 200' on English Message Input
        And I type 'character count exceeds 200' on French Message Input
        And I type 'character count exceeds 200' on German Message Input
        And I type 'character count exceeds 200' on Italian Message Input
        And I click on the Active Message Button
        Then 'The message en may not be greater than 200 characters.' Error mesage appread below English Language Input
        And 'The message fr may not be greater than 200 characters.' Error mesage appread below French Language Input
        And 'The message de may not be greater than 200 characters.' Error mesage appread below German Language Input
        And 'The message it may not be greater than 200 characters.' Error mesage appread below Italian Language Input

    Scenario: 1.42, 1.43 - Validate the Start date and time must be before end date and time.
        When I click on the Create Message Buttton
        Then I will be navigated to the page with url contains 'create'
        When I type '1' on English Message Input
        And I type '1' on French Message Input
        And I type '1' on German Message Input
        And I type '1' on Italian Message Input
        And I type '3' on Banner Start date input
        And I type '2' on Banner end date input
        And I click on the Active Message Button
        Then 'The End date must be a date after or equal to Start date.'. Message is displayed below End Date Field
        When I type '3' on Banner end date input
        And I type '2' on Start time Input
        And I type '1' on End time input
        And I click on the Active Message Button
        Then 'The End date must be a date after or equal to Start date.'. Message is displayed below End Date Field

    Scenario: 1.44 - Validate create the banner
        When I click on the Create Message Buttton
        When I type '1' on English Message Input
        And I type '1' on French Message Input
        And I type '1' on German Message Input
        And I type '1' on Italian Message Input
        And I click on the Active Message Button
        Then I will be navigated to the page with url contains 'banner'
        And I should see the Banner with '1111111' message is displayed

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a property admin account 'adminCompany@cypress.eventwise'
        Then I should see the Banner with '1111111' message is displayed

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a manager account 'manageruser1@cypress.eventwise'
        Then I should see the Banner with '1111111' message is displayed

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a member account 'memberuser1@cypress.eventwise'
        Then I should see the Banner with '1111111' message is displayed

    Scenario: 1.47 - Validate edit the banner
        When I click on Manage Message Button
        Then I will be navigated to the page with url contains 'edit'
        When I type 'Wise' on English Message Input
        And I type 'Wise' on French Message Input
        And I type 'Wise' on German Message Input
        And I type 'Wise' on Italian Message Input
        And I click on the Active Message Button
        And I should see the Banner with 'WiseWiseWiseWiseWiseWiseWiseWise' message is displayed

    Scenario: 1.45,1.48 - Validate delete the banner
        When I click on Delete Message Button
        Then I should see the banner is not visibile

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        Then I should see the banner is not visibile

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a manager account 'manageruser1@cypress.eventwise'
        Then I should see the banner is not visibile

        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a member account 'memberuser1@cypress.eventwise'
        Then I should see the banner is not visibile