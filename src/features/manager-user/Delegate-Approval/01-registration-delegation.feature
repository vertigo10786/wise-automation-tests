Feature: Validate Registration Delegation / Approval Workflow feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'

    Scenario: Validate Admin User Company can able to create virtual event
        When I click on event button on the right menu
        And I click on Add Event button
        When I select Onsite event type
        And I click on next button on type of event form
        Then I navigate to General Form
        When I check "de" language checkbox
        And I check "en" language checkbox
        And I check "it" language checkbox
        And I input on the fields of General information with below information
            | name                  | description             | address        | startDate | startTime | endDate | endTime |
            | Manager Virtual Event | Cypress Automation Test | Han Thuyen, DN | 1         | 8         | 5       | 10      |
        And I select 'Forum' on Type dropdown
        And I select 'Group B' group
        And I check on Event Public checkbox
        And I click on Next Step Button
        Then I navigate to Guest Form
        When I input '5' on Nunber of Place Input
        And I input '3' on Max companions per guest input
        And I check on Workflow Approval checkbox
        # Then 'No managers' the warning message is displayed
        # When I click on Back button
        # And I select 'Group B' group
        # And I click on Next Step Button
        # Then I should see the Dropdown Manager is visible
        And I select 'Manager' on Dropdown manager
        And I check on Delegation of registration checkbox
        And I click on next step button on guest and companions form
        Then I navigate to Minisite Form
        And I should see Paid Ticket checkbox is disabled
        When I click on Next button on Minisite form
        Then I navigate to Option Form
        When I input on contact information form with below field
            | firstName | lastName        | email                       |
            | Eventwise | Automation Test | eventwisetest@eventwise.com |
        And I click on the Next button on contact information form
        Then I navigate to Summary Form
        And I should see the summary of event name "Manager Virtual Event" is displayed with following field
            | eventType | eventName             | eventDiscription        | organizerFirstName | organizerLastName | organizerEmail              | startDate | startTime | endDate | endTime |
            | Onsite    | Manager Virtual Event | Cypress Automation Test | Eventwise          | Automation Test   | eventwisetest@eventwise.com | 1         | 08:00     | 5       | 10:00   |
        When I click on create new event Button
        Then I will be navigated to the page with url contains 'event'
        And I see a new event with name "Manager Virtual Event" is created

    Scenario: C2.1, C2.2,C2.3 - Validate Admin User Company can able to create advanced mini wedsite
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on the button Create a minisite
        Then I will be navigated to the page with url contains 'create'
        When I input 'EventWise Minisite' on Title input
        And I input 'manager-virtual-minisite1' on Access Url input
        And I click on Create button
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Add Page button
        And I choose 'en' option on page language dropdown
        Then I will be navigated to the page with url contains 'create'
        When I input 'Subscribe Form' on Name input
        And I choose 'Subscribe form' on page content type dropdown
        And I click on save button
        Then I should see a new page with name 'Subscribe Form' is created with 'Subscribe Form' type and language 'en'
        And I should see 'Page successfully created.' note is displayed
        When I click on Edit properties button where minisite page with name 'Subscribe Form'
        And I choose 'de' option on edit language dropdown where page name 'Subscribe Form'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'Subscribe Form' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Subscribe Form'
        And I choose 'fr' option on edit language dropdown where page name 'Subscribe Form'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'Subscribe Form' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed

    Scenario: C2.6, C2.7, C2.8 - Validate Admin User Company can able to configurate subscribe form
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Subcribe Form item on left menu sidebar
        Then I will be navigated to the page with url contains 'subscribeForm/edit'
        When I check on I acknowledge checkbox
        And I click on confirm button on confirm modal
        And I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed

    Scenario: C4.1, C4.2 - Validate Admin User Company can able to import guest list and companions
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click Add New Guest Button
        Then I will be navigated to the page with url contains 'create'
        When I input Guest information with below field
            | firstName | lastName | company   | emailAddress          |
            | Eventwise | wiss     | eventwise | cypresstest@gmail.com |
        And I choose 'en' option on language dropdown
        And I click on Save Guest button
        Then I will be navigated to the page with url contains 'guest'
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company   | emailAddress          | language |
            | Eventwise | wiss     | eventwise | cypresstest@gmail.com | en       |
        When I click Add New Guest Button
        When I input Guest information with below field
            | firstName | lastName | company   | emailAddress       |
            | eventwise | wiss     | eventwise | autotest@gmail.com |
        And I choose 'en' option on language dropdown
        And I click on Save Guest button
        Then I will be navigated to the page with url contains 'guest'
        And I should see a new guest is created on guest Table with following informartion
            | firstName | lastName | company   | emailAddress       | language |
            | eventwise | wiss     | eventwise | autotest@gmail.com | en       |

    Scenario: C8.1, C8.3, C8.5 - Validate delegate guest
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Subcribe Form item on left menu sidebar
        Then I will be navigated to the page with url contains 'subscribeForm/edit'
        When I click on Delegation Form Tab
        And I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'autotest@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'autotest@gmail.com'
        And I check on Delegation subscription checkbox
        And I input on delegate input field with following information
            | firstName | lastName | email                  | company |
            | delegate  | guest    | delegatetest@gmail.com | EW      |
        And I click on validate button on register form
        Then I should see a success Pre-subscription registered message visible
        When I visit Eventwise website
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the delegate guest email 'autotest@gmail.com' displayed in Guest delegating section in Guest and Companions table
        When I click on action button where guest email 'cypresstest@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'cypresstest@gmail.com'
        And I check on Delegation subscription checkbox
        And I input on delegate input field with following information
            | firstName | lastName   | email                   | company |
            | guest     | delegation | delegateguest@gmail.com | EW      |
        And I click on validate button on register form
        Then I should see a success Pre-subscription registered message visible

    # Scenario: C9.4 - Validate admin can see guests attributed to managerA
    #     When I click on event button on the right menu
    #     And I click on Open button where event name "Manager Virtual Event" on event list
    #     And I click on Workflow Approval item in left sidebar menu
    #     Then I will be navigated to the page with url contains 'workflow_approval'
    #     When I select manager with name 'Manager' on manager dropdown
    #     And I click on the Show button
    #     Then I should see a the guest with email 'delegatetest@gmail.com' is waiting in the approval workflow list

    Scenario: C9.2, C9.5 - Validate ManagerA can update the status of guest
        When I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a manager account 'manageruser1@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Workflow Approval item in left sidebar menu
        Then I will be navigated to the page with url contains 'workflow_approval'
        Then I should see a the guest with email 'delegateguest@gmail.com' is waiting in the approval workflow list
        And I should see a the guest with email 'delegatetest@gmail.com' is waiting in the approval workflow list
        When I click on Approval button where guest with email 'delegatetest@gmail.com'
        Then I should see a the guest with email 'delegatetest@gmail.com' is not exist on the approval workflow list
        When I click on Declined button where guest with email 'delegateguest@gmail.com'
        And I click on Declined button on warning modal where email 'delegateguest@gmail.com'
        And I click on Account item on right menu
        And I click on the Log out button
        Then I will be navigated to login page
        When I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the Subscribed checkbox is checked where guest email 'delegatetest@gmail.com'
        And I should see the Declined checkbox is checked where guest email 'delegateguest@gmail.com'