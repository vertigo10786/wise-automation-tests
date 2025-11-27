Feature: Validate user can able to create advanced mini wedsite
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'

    Scenario: A2.1,A2.2,A2.3,A2.4,A2.5,A2.6,A2.7 - Validate Admin User Company can able to create advanced mini wedsite
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on the button Create a minisite
        Then I will be navigated to the page with url contains 'create'
        When I input 'EventWise Minisite' on Title input
        And I input 'managerminiwebsite2' on Access Url input
        And I upload people file 'cypress/fixture/ev-img.jpg' by clicking on choose file button
        And I select "Arial" on font dropdown
        And I choose 'rgb(255, 0, 0)' on Menu background color
        And I upload Top Page image file 'cypress/fixture/top-img.png' by clicking on choose file button
        And I select 'Right' on Top Image allignment dropdown
        And I click on Create button
        Then I should see a minisite is created with following info
            | type   | address                                            | pageNumber | language |
            | Public | https://managerminiwebsite2.test.eventdemo.ch/-/fr | 0          | fr       |
            | Public | https://managerminiwebsite2.test.eventdemo.ch/-/de | 0          | de       |
            | Public | https://managerminiwebsite2.test.eventdemo.ch/-/en | 0          | en       |
            | Public | https://managerminiwebsite2.test.eventdemo.ch/-/en | 0          | it       |

    Scenario: A2.8 - Validate user can able to edit properties
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button
        And I input 'EventWise Minisite update' on Title input
        And I input 'managerminisite2' on Access Url input
        And I select "Galeway" on font dropdown
        And I choose 'rgb(254, 253, 23)' on Menu background color
        And I select 'Left' on Top Image allignment dropdown
        And I input '20' on Top Image Size
        And I click on Update button
        Then I should see a minisite is created with following info
            | type   | address                                         | pageNumber | language |
            | Public | https://managerminisite2.test.eventdemo.ch/-/fr | 0          | fr       |
            | Public | https://managerminisite2.test.eventdemo.ch/-/de | 0          | de       |
            | Public | https://managerminisite2.test.eventdemo.ch/-/en | 0          | en       |

    Scenario: A2.9 - Validate user can able to save template
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button
        And I click on Template button
        Then I should see Template section is displayed
        When I click on Save as new Template button on Template section
        And I input 'Manager Template' on create template modal
        And I click on Add Button on create template modal
        Then 'Template successfully added' Message is displayed
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button
        And I click on Template button
        And I select "Arial" on font dropdown
        And I choose 'rgb(255, 0, 0)' on Menu background color
        And I select 'Right' on Top Image allignment dropdown
        And I click on Save as new Template button on Template section
        And I input 'Manager Update' on create template modal
        And I click on Add Button on create template modal
        Then 'Template successfully added' Message is displayed

    Scenario: A2.10, A2.11 - Validate user can able to load and update template
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button
        And I click on Template button
        And I select 'Manager Template' on template dropdown
        And I click on load template button
        Then 'Email template successfully loaded' Message is displayed
        And I should see on Menu background color have 'rgb(254, 253, 23)' value, on Top Image allignment have 'left' value
        When I select 'Manager Update' on template dropdown
        And I click on load template button
        Then 'Email template successfully loaded' Message is displayed
        And I should see on Menu background color have 'rgb(255, 0, 0)' value, on Top Image allignment have 'right' value
        When I input '40' on Title font size input
        And I click on Update an existing template
        And I select "Manager Update" on template dropdown on modal dialog
        And I click on update button on modal dialog
        Then 'Template successfully saved' Message is displayed

    Scenario: A2.12 - Validate user can able delete template
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button
        And I click on Template button
        And I select 'Manager Template' on template dropdown
        And I click on Delete template button
        Then I should see the template name 'Manager Minisite' not exist on template dropdown