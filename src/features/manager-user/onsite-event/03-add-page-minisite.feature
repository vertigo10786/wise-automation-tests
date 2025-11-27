Feature: Validate user can able to add page to mini wedsite
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'

    Scenario: A2.13, A2.17, A2.18, - Validate Admin User Company can able to add page to minisite
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Add Page button
        And I choose 'en' option on page language dropdown
        Then I will be navigated to the page with url contains 'create'
        When I input 'Content' on Name input
        And I choose 'Content' on page content type dropdown
        And I input 'Content-en Content' on page content
        And I click on save button
        Then I should see a new page with name 'Content' is created with 'Content' type and language 'en'
        And I should see 'Page successfully created.' note is displayed
        When I click on Edit properties button where minisite page with name 'Content'
        And I choose 'de' option on edit language dropdown where page name 'Content'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'Content' on Name input
        And I choose 'Content' on page content type dropdown
        And I input 'Content-en Content' on page content
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Content'
        And I choose 'fr' option on edit language dropdown where page name 'Content'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'Content' on Name input
        And I choose 'Content' on page content type dropdown
        And I input 'Content-en Content' on page content
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Content'
        And I choose 'it' option on edit language dropdown where page name 'Content'
        Then I will be navigated to the page with url contains 'edit'
        And I input 'Content' on Name input
        And I choose 'Content' on page content type dropdown
        And I input 'Content-en Content' on page content
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        #Subscribe Form
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Add Page button
        And I choose 'en' option on page language dropdown
        Then I will be navigated to the page with url contains 'create'
        When I input 'SubscribeEn' on Name input
        And I choose 'Subscribe form' on page content type dropdown
        And I click on save button
        Then I should see a new page with name 'SubscribeEn' is created with 'Subscribe form' type and language 'en'
        And I should see 'Page successfully created.' note is displayed
        When I click on Edit properties button where minisite page with name 'SubscribeEn'
        And I choose 'de' option on edit language dropdown where page name 'SubscribeEn'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'SubscribeDe' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        And I click on Advanced mini-wedsite on left sidebar menu
        When I click on Edit properties button where minisite page with name 'SubscribeEn'
        And I choose 'fr' option on edit language dropdown where page name 'SubscribeEn'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'SubscribeFr' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'SubscribeEn'
        And I choose 'it' option on edit language dropdown where page name 'SubscribeEn'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'SubscribeDe' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        #Survey
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Add Page button
        And I choose 'en' option on page language dropdown
        Then I will be navigated to the page with url contains 'create'
        When I input 'Survey' on Name input
        And I choose 'Survey' on page content type dropdown
        And I click on save button
        Then I should see a new page with name 'Survey' is created with 'Survey' type and language 'en'
        And I should see 'Page successfully created.' note is displayed
        When I click on Edit properties button where minisite page with name 'Survey'
        And I choose 'de' option on edit language dropdown where page name 'Survey'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'Survey' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Survey'
        And I choose 'fr' option on edit language dropdown where page name 'Survey'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'Survey' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Survey'
        And I choose 'it' option on edit language dropdown where page name 'Survey'
        Then I will be navigated to the page with url contains 'edit'
        When I input 'Survey' on Name input
        And I click on save button
        Then I should see 'Page successfully edited.' note is displayed

        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Add Page button
        And I choose 'en' option on page language dropdown
        Then I will be navigated to the page with url contains 'create'
        And I input 'Survey-delete' on Name input
        And I choose 'Survey' on page content type dropdown
        And I click on save button
        Then I should see a new page with name 'Survey-delete' is created with 'Survey' type and language 'en'

    Scenario: A2.19 - Validate Admin User Company can able to save as new template
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Survey-delete'
        And I choose 'en' option on edit language dropdown where page name 'Survey-delete'
        And I input 'Content-en Content' on page content
        And I click on Template button
        And I click on Save as new Template button on Template section
        And I input 'page-template' on create template modal
        And I click on Add Button on create template modal
        Then 'Template successfully added' Message is displayed

    Scenario: A2.20,A2.22 - Validate Admin User Company can able to load and update an existing template
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Survey-delete'
        And I choose 'en' option on edit language dropdown where page name 'Survey-delete'
        And I click on Template button
        And I select 'page-template' on template dropdown
        And I click on load template button
        Then 'Email template successfully loaded' Message is displayed
        And I should see on Page Content have value 'Content-en Content'
        When I click on save button
        Then I should see 'Page successfully edited.' note is displayed
        When I input 'update template' on page content
        And I click on Template button
        And I click on Update an existing template
        And I select 'page-template' on template dropdown on modal dialog
        And I click on update button on modal dialog
        Then 'Template successfully saved' Message is displayed
        When I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Survey-delete'
        And I choose 'de' option on edit language dropdown where page name 'Survey-delete'
        And I click on Template button
        And I select 'page-template' on template dropdown
        And I click on load template button
        Then 'Email template successfully loaded' Message is displayed
        And I should see on Page Content have value 'update template'

    Scenario: A2.21 - Validate user can able delete template
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on Edit properties button where minisite page with name 'Survey-delete'
        And I choose 'en' option on edit language dropdown where page name 'Survey-delete'
        And I click on Template button
        And I select 'page-template' on template dropdown
        And I click on Delete template button
        Then I should see the template name 'page-template' not exist on template dropdown

    Scenario: A2.23 - Validate user can able delete page
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Advanced mini-wedsite on left sidebar menu
        And I click on delete button where minisite page with name 'Survey-delete'
        And I click on the Confirm button on window popup
        Then I should see page with name 'Survey-delete' not exist on page section