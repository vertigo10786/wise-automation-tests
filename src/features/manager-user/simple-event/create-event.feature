Feature: Validate user can able to create Simple event

  Background: Access to EventWise app
    Given I visit Eventwise website
    And I login with a manager account 'manageruser1@cypress.eventwise'

  Scenario: Validate Admin User Company can able to create simple event
    #D1.1, D1.2, D1.3, D1.4, D1.5, D1.6, D1.7, D1.8, D1.9, D1.10, D1.11, D1.12, D1.13, D1.14, D1.15,D1.16, D1.17, D1.18
    When I click on event button on the right menu
    And I click on Add Event button
    Then I will be navigated to the page with url contains 'create'
    And I should see the event types is displayed on event type form
    When I select Onsite event type
    And I click on next button on type of event form
    Then I navigate to General Form
    And I should see the required field include Name field, Address field, Type field, Start date field, End date field are displayed
    And I should see laguagues field visibile with 3 languages
    When I check "en" language checkbox
    And I uncheck "fr" language checkbox
    And I input on the General information fields with below information
      | name                 | description             | address        | startDate | startTime | endDate | endTime |
      | Manager Simple Event | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
    And I select 'Forum' on Type dropdown
    And I input subscription Dealine as '1' day later
    And I input subscription time as '14'
    And I input unsubscription Dealine as '2' day later
    And I input unsubscription time as '14'
    And I select 'AdminCategories' on categories dropdown
    And I select 'Group A' group
    And I click on Next Step Button
    Then I navigate to Guest Form
    # Validate Guest Step
    And I should see required field visibile
    When I input '5' on Nunber of Place Input
    And I input '3' on Max companions per guest input
    And I click on next step button on guest and companions form
    Then I navigate to Minisite Form
    #validate Minisite Step and Contact information step
    When I click on Next button on Minisite form
    Then I navigate to Option Form
    When I input on contact information form with below field
      | firstName | lastName        | email                       |
      | Eventwise | Automation Test | eventwisetest@eventwise.com |
    And I click on the Next button on contact information form
    Then I navigate to Summary Form
    And I should see the summary of event name "Manager Simple Event" is displayed with following field
      | eventType | eventName            | eventDiscription        | location      | organizerFirstName | organizerLastName | organizerEmail              |
      | Onsite    | Manager Simple Event | Cypress Automation Test | Han Thuyen DN | Eventwise          | Automation Test   | eventwisetest@eventwise.com |
    And The event time is displayed with below field
      | startDate | endingDate | subscriptionDeadline | unsubscriptionDeadline | startTime |
      | 1         | 5          | 1                    | 2                      | 8:00      |
    When I click on create new event Button
    Then I will be navigated to the page with url contains 'event'
    And I see a new event with name "Manager Simple Event" is created with following field
      | eventName            | eventDescription        | numberPlace | maxCompanionGuest | allowGuestModify | type  | location       | startDate | startTime | endDate | endTime |
      | Manager Simple Event | Cypress Automation Test | 5           | Yes               | No               | Forum | Han Thuyen, DN | 1         | 08:00     | 5       | 10:00   |

  Scenario: D2.1, D2.2,D2.3 D2.4, D2.5 - Validate create simple mini-site
    When I click on event button on the right menu
    And I click on Open button where event name "Manager Simple Event" on event list
    And I click on mini-site item on left sidebar menu
    Then I will be navigated to the page with url contains 'subscribeForm'
    When I check on I acknowledge checkbox
    And I click on confirm button on confirm modal
    Then The minisite displayed with form tab, layout tab, save button, cancel button, preview button
    When I click on Checkbox Button and type 'phone' on header input
    And I click on single text Button and type 'phone_number' on header input
    And I click on layout Tab
    And I add layout with dynamic content
    And I click on Save Button on Subscribe Form page
    Then 'Modifications saved' Message is displayed
    When I click on preview button on simple minisite
    Then I will be navigated to the page with url contains 'subscribe'

  Scenario: D2.6 - Validate save template on simple mini-site
    When I click on event button on the right menu
    And I click on Open button where event name "Manager Simple Event" on event list
    And I click on mini-site item on left sidebar menu
    Then I will be navigated to the page with url contains 'subscribeForm'
    When I click on layout Tab
    And I click on Template button
    Then I should see Template section is displayed
    When I click on Save as new Template button and set template name 'Simple Template'
    Then 'Template successfully saved' Message is displayed

  Scenario: D2.7, D2.9 - Validate load and update template on simple mini-site
    When I click on event button on the right menu
    And I click on Open button where event name "Manager Simple Event" on event list
    And I click on mini-site item on left sidebar menu
    Then I will be navigated to the page with url contains 'subscribeForm'
    When I click on layout Tab
    And I click on Template button
    Then I should see Template section is displayed
    And I select 'Simple Template' on template dropdown
    And I click on load template button
    Then 'Email template successfully loaded' Message is displayed
    When I click on Update an existing template
    And I select "Simple Template" on template dropdown on modal dialog
    When I click on update button on modal dialog
    Then 'Template successfully saved' Message is displayed

  Scenario: D2.8 - Validate user can able delete template
    When I click on event button on the right menu
    And I click on Open button where event name "Manager Simple Event" on event list
    And I click on mini-site item on left sidebar menu
    Then I will be navigated to the page with url contains 'subscribeForm'
    When I click on layout Tab
    And I click on Template button
    And I select 'Simple Template' on template dropdown
    And I click on Delete template button
    Then I should see the template name 'Simple Minisite' not exist on template dropdown

  Scenario: D3.1 - Validate User can able to download preview ticket
    When I click on event button on the right menu
    And I click on Open button where event name "Manager Simple Event" on event list
    And I click on the Entry Ticket item on left sidebar menu
    Then I will be navigated to the page with url contains 'ticket'
    When I click on Download Ticket button
    And I choose 'en' option on page language dropdown
    Then I should see downloaded file with name "ticket.pdf" is downloaded

  Scenario: D3.4 - Validate User can able to create entry ticket
    When I click on event button on the right menu
    And I click on Open button where event name "Manager Simple Event" on event list
    And I click on the Entry Ticket item on left sidebar menu
    Then I will be navigated to the page with url contains 'ticket'
    When I upload image file 'cypress/fixture/bmp-image.bmp' by clicking on the choose file button on image upper left side section
    And I upload image file 'cypress/fixture/top-img.png' by clicking on the choose file button on image bottom part section
    And I click on Update ticket button
    Then I should see imported image is displayed on image 1 field and image 2 field

  Scenario: D4.1, D4.2 - Validate User register and export Guest
    When I click on event button on the right menu
    And I click on Open button where event name "Manager Simple Event" on event list
    And I click on Guest and Companions item on left sidebar menu
    Then I will be navigated to the page with url contains 'guest'
    When I click on import button
    And I upload file 'cypress/fixture/guest-companion.xlsx'
    Then I will be navigated to the page with url contains 'guest'
    When I drag firstname field to firstname collumn
    And I drag lastname field to lastname collumn
    And I drag email field to E-Mail Address collumn
    And I drag company field to company collumn
    And I drag language field to language collumn
    And I click on Confirm the importation button
    And I should see a new guest is created on guest Table with following informartion
      | firstName | lastName        | company | emailAddress       | language |
      | eventwise | wiss            | 2       | leotest@gmail.com  | en       |
      | cypress   | Automation Test | 1       | leotest1@gmail.com | en       |
