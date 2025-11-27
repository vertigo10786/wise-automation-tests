
Feature: 1.11 Verify Reached Limit Event Feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login by super admin account

    Scenario: 5.10, 6.31, 6.32 - Validate a default list is created when create a new company
        When I click on Add Company button
        And I input company information with the following field
            | companyName  | firstName | lastName | Phone      | EmailAdress            |
            | LimitCompany | Reached   | CH       | 0909090909 | reachedlimit@gmail.com |
        And I input the company time with below information
            | startDate | startTime | endDate | endTime |
            | -1        | 05:00     | 8       | 10:00   |
        And I input '1' on limit reached input
        And I click on "Yes" Input on Two-factor authentication field
        And I click on Update Button on Edit Company Page
        Then I will be navigated to the page with url contains 'companies'
        And I should see the company with name 'LimitCompany' visible on company list
        When I click on the open button where company name 'LimitCompany'
        Then I will be navigated to the page with url contains 'users'
        When I click on language button and choose 'en' option
        Then the Language Dropdown should have value 'en'
        When I click on event button on the right menu
        And I click on Decline button on Two-Factor Authentication modal

        And I click on Configarution button on the right menu
        And I click on categories button on left menu sidebar
        Then I will be navigated to the page with url contains 'categories'
        When I click on Create a new category button on Categories section
        And I input on category form with following field
            | name            | description           |
            | AdminCategories | Eventwise Application |
        And I click on create a new category button on create category form
        Then I should see a category name "AdminCategories" is created on categories Table
        When I click on event button on the right menu

        And I click on Add Event button
        Then I will be navigated to the page with url contains 'create'
        When I select Onsite event type
        And I click on next button on type of event form
        Then I will be navigated to the page with url contains 'create'
        When I check "en" language checkbox
        And I uncheck "fr" language checkbox
        And I input on the General information fields with below information
            | name        | description  | address        | startDate | startTime | endDate | endTime |
            | Limit Event | Waiting List | Han Thuyen, DN | 1         | 8         | 5       | 10      |
        And I select 'Forum' on Type dropdown
        And I select 'AdminCategories' on categories dropdown
        And I select 'Default' group
        And I click on Next Step Button
        Then I will be navigated to the page with url contains 'create'
        # Validate Guest Step
        And I should see required field visibile
        When I input '5' on Nunber of Place Input
        And I input '2' on Max companions per guest input
        And I click on next step button on guest and companions form
        Then I will be navigated to the page with url contains 'create'
        #validate Minisite Step and Contact information step
        When I click on Next button on Minisite form
        Then I will be navigated to the page with url contains 'create'
        When I input on contact information form with below field
            | firstName | lastName        | email                       |
            | Eventwise | Automation Test | eventwisetest@eventwise.com |
        And I click on the Next button on contact information form
        Then I will be navigated to the page with url contains 'create'
        And I should see the summary of event name "Limit Event" is displayed with following field
            | eventType | eventName   | eventDiscription | location      | organizerFirstName | organizerLastName | organizerEmail              |
            | Onsite    | Limit Event | Waiting List     | Han Thuyen DN | Eventwise          | Automation Test   | eventwisetest@eventwise.com |
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Limit Event" is created
        When I click on event button on the right menu
        When I click on Duplicate button where event name 'Limit Event'
        Then The limit reached modal is displayed
        When I visit Eventwise website
        When I click on the edit button where company name 'LimitCompany'
        Then I will be navigated to the page with url contains 'edit'
        When I input '2' on limit reached input
        And I click on "No" Input on Two-factor authentication field
        And I click on Update Button on Edit Company Page
        Then I will be navigated to the page with url contains 'companies'
        # And I should see the Events Block of company 'LimitCompany' have value '1/2'
        When I click on the open button where company name 'LimitCompany'
        Then I will be navigated to the page with url contains 'users'
        When I click on event button on the right menu
        When I click on Duplicate button where event name 'Limit Event'
        Then I should see a new event is create with name '[Copy] Limit Event'

    Scenario: 1.17 1.18 Verify the user can see the reports to monitor the usage of events within their accounts
        When I click on the open button where company name 'LeoTran'
        And I click on event button on the right menu
        And I click on statistic button
        Then The report is displayed with Events statistics, Guest statistics, Groups field
        When I click on the Export XLS Format button
        Then The report is downloaded in XLS format
