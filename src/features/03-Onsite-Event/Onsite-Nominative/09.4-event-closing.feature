Feature: Validate user can able work with guest and companion
  Background: Access to EventWise app
    Given I visit Eventwise website
    And I login with a property admin account 'adminCompany@cypress.eventwise'

  Scenario: A12.1, A12.2, A12.3 - Validate user able to anonymise guest
    When I click on event button on the right menu
    And I click on Open button where event name "Eventwise Event" on event list
    And I click on Guest and Companions item on left sidebar menu
    Then I will be navigated to the page with url contains 'guest'
    When I click on anonymise button
    And I type password on confirm pasword input
    And I click on confirm button on anonymisation of guest list modal
    Then 'Anonymisation done' Message is displayed

  Scenario: A12.4 - Validate user can delete all guest
    When I click on event button on the right menu
    And I click on Open button where event name "Eventwise Event" on event list
    And I click on Guest and Companions item on left sidebar menu
    Then I will be navigated to the page with url contains 'guest'
    When I click on Delete all guest button
    And I click on confirm button on confirm modal
    Then 'All guests of this event have been properly deleted.' Message is displayed