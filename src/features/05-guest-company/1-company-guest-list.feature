Feature: Validate guest company
  Background: Access to EventWise app
    Given I visit Eventwise website
    And I login with a property admin account 'adminCompany@cypress.eventwise'

  Scenario: 6.23, 6.24, 6.25 - Validate Admin User Company can able to import guest list and companions
    When I click on event button on the right menu
    And I click on Open button where event name "Eventwise Event" on event list
    And I click on Guest and Companions item on left sidebar menu
    Then I will be navigated to the page with url contains 'guest'
    When I click on import button
    And I click on Select Guest in database button
    And I click on select all guest button
    And I click on the Add button on import guest modal
    And I click on Yes button on warning modal
    Then I should see an imported guest list is created with below informartion
      | guestList | firstName | lastName | company | emailAddress             | language |
      | Default   | company   | guest    | 1       | guestcompany+4@gmail.com | en       |
      | Default   | Company   | Guest    | 1       | guestcompany+3@gmail.com | en       |
      | Default   | Guest     | Company  | 2       | guestcompany+1@gmail.com | en       |
      | Default   | guest     | company  | 1       | guestcompany+2@gmail.com | en       |

  Scenario: 6.3, 6.44, 6.45 - Validate duplicate when import guest list
    When I click on Guest button on the top menu
    Then I will be navigated to the page with url contains 'guest'
    When I upload company guest file 'cypress/fixture/company-guest.xlsx'
    And I click on the input where guest list name 'Default'
    And I drag firstname field to firstname collumn
    And I drag lastname field to lastname collumn
    And I drag email field to E-Mail Address collumn
    And I drag company field to company collumn
    And I drag language field to language collumn
    And I click on Confirm the importation button
    Then I will be navigated to the page with url contains 'duplicate'
    When I click on conflick back button
    Then I should see the Duplicate warning icon is visibile
    And I should see the Duplicate email visibile on email collumn on the Company guest list
    When I click on Duplicate warning icon
    And I click on Process duplicates Button on Warning modal
    Then I will be navigated to the page with url contains 'duplicate'
    When I click on Retain button where email 'guestcompany+1@gmail.com'
    And I click conflict confirm button
    And I click on Retain button where email 'guestcompany+2@gmail.com'
    And I click conflict confirm button
    And I click on Retain button where email 'guestcompany+3@gmail.com'
    And I click conflict confirm button
    And I click on Retain button where email 'guestcompany+4@gmail.com'
    And I click conflict confirm button
    And I click on conflick back button
    Then I should see the Duplicate warning icon is not exist
    And The Duplicate email not exist on email collumn on the Company guest list

  Scenario: Validate Duplicate Guest on Guest Event
    When I click on event button on the right menu
    And I click on Open button where event name "Simple Event" on event list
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
    Then I will be navigated to the page with url contains 'duplicate'
    When I click on conflick back button
    Then I should see the Duplicate warning icon is visibile
    And I should see the Duplicate email visibile on email collumn
    When I click on Duplicate warning icon
    And I click on Process duplicates Button on Warning modal
    Then I will be navigated to the page with url contains 'duplicate'
    When I click on Retain button where email 'leotest@gmail.com'
    And I click conflict confirm button
    And I click on Retain button where email 'leotest1@gmail.com'
    And I click conflict confirm button
    And I click on conflick back button
    # Then I should see the Duplicate warning icon is not exist
    And The Duplicate email not exist on email collumn

  Scenario: 6.6 - Validate download guest company list
    When I click on Guest button on the top menu
    Then I will be navigated to the page with url contains 'guest'
    When I click on Download XLS format button
    Then I should see downloaded file with name "export_guest_shared_list.xlsx" is downloaded