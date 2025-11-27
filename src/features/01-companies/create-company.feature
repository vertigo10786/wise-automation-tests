Feature: User can able to create company
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account

    Scenario: 5.10, 6.31, 6.32 - Validate a default list is created when create a new company
        When I click on language button and choose 'en' option
        And I click on Add Company button
        And I input company information with the following field
            | companyName | firstName | lastName | Phone      | EmailAdress       |
            | EW          | Eventwise | CH       | 0909090909 | test@eventwise.ch |
        And I input the company time with below information
            | startDate | startTime | endDate | endTime |
            | -1        | 05:00     | 8       | 10:00   |
        Then The 2FA is set as "Yes" by default
        And I click on "Yes" Input on Two-factor authentication field
        And I click on Update Button on Edit Company Page
        Then I will be navigated to the page with url contains 'companies'
        And I should see the company with name 'EW' visible on company list
        When I click on Add Company button
        And I input company information with the following field
            | companyName | firstName | lastName | Phone      | EmailAdress          |
            | LeoTest     | Leo       | Test     | 0979979979 | leotest@eventwise.ch |
        And I input the company time with below information
            | startDate | startTime | endDate | endTime |
            | -1        | 05:00     | 8       | 10:00   |
        And I click on "No" Input on Two-factor authentication field
        And I click on Update Button on Edit Company Page
        Then I will be navigated to the page with url contains 'companies'
        And I should see the company with name 'EW' visible on company list
        When I click on the open button where company name 'EW'
        And I click on Guest button on the top menu
        Then I will be navigated to the page with url contains 'guests'
        When I click on Guest list item on left sidebar
        Then I will be navigated to the page with url contains 'guest-lists'
        And I should see the guest list with name 'Default' is visible
        And The guest list with name 'Default' can not delete