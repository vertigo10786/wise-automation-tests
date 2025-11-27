Feature: Validate add/import guest
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Event A - No Nominative" on event list

    Scenario: Validate Import guests via XLXS
        When I click on Guest and Companions item on left sidebar menu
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
            | firstName | lastName | company | emailAddress      | language |
            | eventwise | wiss     | 2       | leotest@gmail.com | en       |

    Scenario: Validate Add guests manually
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I click Add New Guest Button
        Then I will be navigated to the page with url contains 'create'
        And I input Guest information with below field
            | firstName | lastName | company | emailAddress          |
            | guest     | test     | wise    | guest.test1@gmail.com |
        And I choose 'en' option on language dropdown
        And I click on Save Guest button
        Then I will be navigated to the page with url contains 'guest'
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company | emailAddress          | language |
            | guest     | test     | wise    | guest.test1@gmail.com | en       |

    Scenario: Validate that user can access subscription from Action in Guest and Companions
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'guest.test1@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'guest.test1@gmail.com'
        Then I will be navigated to the page with url contains 'subscribe'