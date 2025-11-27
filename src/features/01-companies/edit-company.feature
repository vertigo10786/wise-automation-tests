Feature: Edit Company
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account
    Scenario: 1.2 - Validate user can able to edit company
        When I click on the edit button where company name 'LeoTest'
        Then I will be navigated to the page with url contains 'edit'
        When I input company information with the following field
            | companyName | firstName | lastName | Phone      | EmailAdress        |
            | LeoTran     | Cypress   | Test     | 0909090909 | cypresstest@ew.com |
        And I click on Update Button on Edit Company Page
        Then I will be navigated to the page with url contains 'companies'
        And I should see the company with name 'LeoTest' is changed to 'LeoTran'