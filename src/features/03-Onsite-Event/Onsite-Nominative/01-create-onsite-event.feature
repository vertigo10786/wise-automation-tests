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
    And I should see the required field include Name field, Address field, Type field, Start date field, End date field are displayed
    And I should see laguagues field visibile with 3 languages
    When I check "de" language checkbox
    Then I should see a name input and a description input with label "de" is displayed
    When I check "en" language checkbox
    Then I should see the a name input and a description input with label "en" is displayed
    When I uncheck "de" language checkbox
    Then I should see a name input and a description input with label "de" is hidden
    When I uncheck "en" language checkbox
    Then I should see a name input and a description input with label "en" is hidden
    When I check "de" language checkbox
    And I check "en" language checkbox
    And I check "it" language checkbox
    And I check on Allow Guest Categories
    And I click on add guest categories button
    And I input 'Cypress' on guest categories input
    Then I should see a new categories with name 'Cypress' is created
    When I click on add guest categories button
    And I input 'Eventwise' on new guest categories input
    And I input on the fields of General information with below information
      | name            | description             | address        | startDate | startTime | endDate | endTime |
      | Eventwise Event | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
    And I select 'Forum' on Type dropdown
    And I input subscription Dealine as '1' day later
    And I input subscription time as '14'
    And I input unsubscription Dealine as '1' day later
    And I input unsubscription time as '14'
    And I input unsubscription Dealine as '2' day later
    And I input unsubscription time as '14'
    Then The error message should not be displayed
    When I select 'AdminCategories' on categories dropdown
    And I check on Event Public checkbox
    And I click on Next Step Button
    #2.24 validate Group field is a required field
    Then "This field is required" The error Message is displayed
    When I select 'Group A' group
    And I click on Next Step Button
    Then I navigate to Guest Form
    # A1.8, A1.10, A1.11, A1.12 -  Validate Guest Step
    When I should see required field visibile
    And I input '6' on Nunber of Place Input
    And I input '3' on Max companions per guest input
    And I check on Allow guests to modify their registration checkbox
    And I check on Delegation of registration checkbox
    And I click on next step button on guest and companions form
    Then I navigate to Minisite Form
    And I should see Paid Ticket checkbox is disabled
    When I click on Back button
    Then I navigate to Guest Form
    When I uncheck on Delegation of registration checkbox
    And I check on Enabe support of nominative companions checkbox
    And I click on next step button on guest and companions form
    Then I navigate to Minisite Form
    # A1.16,A1.17,A1.18,A1.19,A1.20,A1.21,A1.22,A1.23 - Validate Minisite Step and Contact information step
    And I should see Paid Ticket checkbox is enabled
    When I click on Next button on Minisite form
    Then I navigate to Option Form
    And I should see the Back button visible
    When I click on the Next button on contact information form
    Then I navigate to Summary Form
    And I should see Paid Ticket field have value 'N'
    When I click on Back button
    Then I navigate to Option Form
    And I should see the contact input field is visibile
    And I should see the Back button visible
    When I click on Back button
    Then I navigate to Minisite Form
    When I check on paid ticket checkbox
    Then I should see payment field and ticket price field are visibile
    When I click on Manual by invoice input
    Then I should see required filed visibile on Invoice Address field
    When I input on Invoice Address section with following field
      | companyName | address | postalCode | ibanNumber            |
      | 123123      | 123123  | 550000     | CH4431999123000889012 |
    And I choose country is 'Fr - France'
    And I input '10' on Ticket Price input
    And I choose 'CHF' on Curreny dropdown
    And I choose 'EUR' on Curreny dropdown
    And I choose 'USD' on Curreny dropdown
    And I click on Next button on Minisite form
    Then I navigate to Option Form
    When I input on contact information form with below field
      | firstName | lastName        | email                       |
      | Eventwise | Automation Test | eventwisetest@eventwise.com |
    And I click on the Next button on contact information form
    Then I navigate to Summary Form
    # A1.24,A1.25,A1.27 - Validate Summary Step
    And I should see Paid Ticket field have value 'Y'
    And I should see the summary of event name "Eventwise Event" is displayed with following field
      | eventType | eventName       | eventDiscription        | location      | organizerFirstName | organizerLastName | organizerEmail              |
      | Onsite    | Eventwise Event | Cypress Automation Test | Han Thuyen DN | Eventwise          | Automation Test   | eventwisetest@eventwise.com |
    And I see the summary information with below field
      | publicEvent | recapcha | type  | numberOfPlace | maxCompanionPerGuest | allowGuestModify | workflowApproval | minisiteType | paidTicketing |
      | Y           | N        | Forum | 6             | 3                    | Y                | N                | N            | Advanced      |
    And The event time is displayed with below field
      | startDate | endingDate | subscriptionDeadline | unsubscriptionDeadline | startTime |
      | 1         | 5          | 1                    | 2                      | 8:00      |
    When I click on create new event Button
    Then I will be navigated to the page with url contains 'event'
    And I see a new event with name "Eventwise Event" is created with following field
      | eventName       | eventDescription        | numberPlace | maxCompanionGuest | allowGuestModify | type  | location       | startDate | startTime | endDate | endTime |
      | Eventwise Event | Cypress Automation Test | 6           | Yes               | Yes              | Forum | Han Thuyen, DN | 1         | 08:00     | 5       | 10:00   |
    And The approval workflow item not exist on left menu sidebar

  Scenario: Validate Admin User Company can able to create ONSITE event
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
      | name          | description             | address        | startDate | startTime | endDate | endTime |
      | Cypress Event | Cypress Automation Test | Han Thuyen, DN | -5        | 8         | -1      | 10      |
    And I select 'Forum' on Type dropdown
    When I select 'AdminCategories' on categories dropdown
    When I select 'Group A' group
    And I input subscription Dealine as '-5' day later
    And I input unsubscription Dealine as '-1' day later
    And I check on Event Public checkbox
    And I click on Next Step Button
    Then I navigate to Guest Form
    When I input '5' on Nunber of Place Input
    And I input '3' on Max companions per guest input
    And I check on Enabe support of nominative companions checkbox
    And I check on Allow guests to modify their registration checkbox
    And I click on next step button on guest and companions form
    Then I navigate to Minisite Form
    When I click on Next button on Minisite form
    Then I navigate to Option Form
    When I click on the Next button on contact information form
    Then I navigate to Summary Form
    And I should see Paid Ticket field have value 'N'
    When I click on create new event Button
    Then I will be navigated to the page with url contains 'event'
    And I see a new event with name "Cypress Event" is created with following field
      | eventName     | eventDescription        | numberPlace | maxCompanionGuest | allowGuestModify | type  | location       | startDate | startTime | endDate | endTime |
      | Cypress Event | Cypress Automation Test | 5           | Yes               | Yes              | Forum | Han Thuyen, DN | -5        | 08:00     | -1      | 10:00   |
    And The approval workflow item not exist on left menu sidebar

  Scenario: A1.28 - Validate Admin User Company can able to cancel on create event
    #general step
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
      | name        | description             | address        | startDate | startTime | endDate | endTime |
      | Cancel Test | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
    And I select 'Forum' on Type dropdown
    And I select 'AdminCategories' on categories dropdown
    And I select 'Group A' group
    And I click on Cancel Button on the geneal information form
    And I click on confirm button on confirm modal
    Then I will be navigated to the page with url contains 'event'
    And I should see the event name 'Cancel Test' not exist on event list
    #guest step
    When I click on Add Event button
    Then I will be navigated to the page with url contains 'create'
    When I select Onsite event type
    And I click on next button on type of event form
    Then I navigate to General Form
    When I check "de" language checkbox
    And I check "en" language checkbox
    And I check "it" language checkbox
    And I input on the fields of General information with below information
      | name        | description             | address        | startDate | startTime | endDate | endTime |
      | Cancel Test | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
    And I select 'Forum' on Type dropdown
    And I select 'AdminCategories' on categories dropdown
    And I select 'Group A' group
    And I click on Next Step Button
    Then I navigate to Guest Form
    When I input '5' on Nunber of Place Input
    And I input '3' on Max companions per guest input
    And I click on Cancel Button on the guest and companions form
    And I click on confirm button on confirm modal
    Then I will be navigated to the page with url contains 'event'
    And I should see the event name 'Cancel Test' not exist on event list
    #minisite
    When I click on Add Event button
    When I select Onsite event type
    And I click on next button on type of event form
    Then I navigate to General Form
    When I check "de" language checkbox
    And I check "en" language checkbox
    And I check "it" language checkbox
    And I input on the fields of General information with below information
      | name        | description             | address        | startDate | startTime | endDate | endTime |
      | Cancel Test | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
    And I select 'Forum' on Type dropdown
    And I select 'AdminCategories' on categories dropdown
    And I select 'Group A' group
    And I click on Next Step Button
    Then I navigate to Guest Form
    When I input '5' on Nunber of Place Input
    And I input '3' on Max companions per guest input
    And I click on next step button on guest and companions form
    Then I navigate to Minisite Form
    When I check on paid ticket checkbox
    And I click on Manual by invoice input
    And I input on Invoice Address section with following field
      | companyName | address | postalCode | ibanNumber            |
      | 123123      | 123123  | 550000     | CH4431999123000889012 |
    And I choose country is 'Fr-France'
    And I input '10' on Ticket Price input
    And I click on Cancel Button on the minisite form
    And I click on confirm button on confirm modal
    Then I will be navigated to the page with url contains 'event'
    And I should see the event name 'Cancel Test' not exist on event list
    #Organizer Step
    When I click on Add Event button
    Then I will be navigated to the page with url contains 'create'
    When I select Onsite event type
    And I click on next button on type of event form
    Then I navigate to General Form
    When I check "de" language checkbox
    And I check "en" language checkbox
    And I check "it" language checkbox
    And I input on the fields of General information with below information
      | name        | description             | address        | startDate | startTime | endDate | endTime |
      | Cancel Test | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
    And I select 'Forum' on Type dropdown
    And I select 'AdminCategories' on categories dropdown
    And I select 'Group A' group
    And I click on Next Step Button
    Then I navigate to Guest Form
    When I input '5' on Nunber of Place Input
    And I input '3' on Max companions per guest input
    And I click on next step button on guest and companions form
    Then I navigate to Minisite Form
    When I check on paid ticket checkbox
    And I click on Manual by invoice input
    And I input on Invoice Address section with following field
      | companyName | address    | postalCode | ibanNumber            |
      | EventWise   | Han Thuyen | 550000     | CH4431999123000889012 |
    And I choose country is 'Fr-France'
    And I input '10' on Ticket Price input
    And I click on Next button on Minisite form
    Then I navigate to Option Form
    And I should see the contact input field is visibile
    When I click on Back button
    Then I navigate to Minisite Form
    When I click on Next button on Minisite form
    Then I navigate to Option Form
    When I input on contact information form with below field
      | firstName | lastName        | email                       |
      | Eventwise | Automation Test | eventwisetest@eventwise.com |
    And I click on Cancel button on the organizer form
    And I click on confirm button on confirm modal
    Then I will be navigated to the page with url contains 'event'
    And I should see the event name 'Cancel Test' not exist on event list
    #Summary Step
    When I click on Add Event button
    Then I will be navigated to the page with url contains 'create'
    When I select Onsite event type
    And I click on next button on type of event form
    Then I navigate to General Form
    When I check "de" language checkbox
    And I check "en" language checkbox
    And I check "it" language checkbox
    And I input on the fields of General information with below information
      | name        | description             | address        | startDate | startTime | endDate | endTime |
      | Cancel Test | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
    And I select 'Forum' on Type dropdown
    And I select 'AdminCategories' on categories dropdown
    And I select 'Group A' group
    And I click on Next Step Button
    Then I navigate to Guest Form
    When I input '5' on Nunber of Place Input
    And I input '3' on Max companions per guest input
    And I click on next step button on guest and companions form
    Then I navigate to Minisite Form
    When I check on paid ticket checkbox
    And I click on Manual by invoice input
    And I input on Invoice Address section with following field
      | companyName | address    | postalCode | ibanNumber            |
      | EventWise   | Han Thuyen | 550000     | CH4431999123000889012 |
    And I choose country is 'Fr-France'
    And I input '10' on Ticket Price input
    And I click on Next button on Minisite form
    Then I navigate to Option Form
    When I input on contact information form with below field
      | firstName | lastName        | email                       |
      | Eventwise | Automation Test | eventwisetest@eventwise.com |
    And I click on the Next button on contact information form
    Then I navigate to Summary Form
    When I click on Cancel button on the summary form
    And I click on confirm button on confirm modal
    Then I will be navigated to the page with url contains 'event'
    And I should see the event name 'Cancel Test' not exist on event list