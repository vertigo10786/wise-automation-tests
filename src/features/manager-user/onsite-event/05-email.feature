
Feature: Validate Event email
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list

    Scenario: 2.51 - Validate fields are displaye when SMTP is configured
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        Then I should see The From Name input and From mail address input are displayed

    Scenario: A5.1, A5.2, A5.3, A5.4 - Validate user can add an invitation
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Add an invitation Button
        Then I will be navigated to the page with url contains 'createInvit'
        #Send the email with "default email"
        And I should see default email have name 'no-reply@eventwise.ch'
        When I type 'Template Invitation MailMail' on object input
        And I select 'phone_number' on Mail Collumn dropdown
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        #A5.5 Validate Add link to subscription on minisite
        When I add link to subscription on minisite
        #A5.6 Add Merge tag for guest "phone_number"
        And I add merge tag for guest 'phone_number'
        And I click on the Guest Tab button
        And I click on Select All Guest button on Filter row
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Send button
        And I type password on confirm pasword input
        And I click on Send button on confirm modal
        Then I should see the success icon is displayed
        When I click on email item on left sidebar menu
        Then I should see an invitation with name 'Template Invitation MailMail' is displayed on Invitaiton Email section

    Scenario: A5.8 - Validate user can add another email
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Add an other Button
        Then I will be navigated to the page with url contains 'createOther'
        And I should see default email have name 'no-reply@eventwise.ch'
        When I type 'Template Other Email' on object input
        And I select 'phone_number' on Mail Collumn dropdown
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Guest Tab button
        And I click on Select All Guest button on Filter row
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Send button
        And I type password on confirm pasword input
        And I click on Send button on confirm modal
        Then I should see the success icon is displayed
        When I click on email item on left sidebar menu
        Then I should see an invitation with name 'Template Other Email' is displayed on Others Email section

    Scenario: A5.28, A5.39, A5.30, A5.31, A5.32 - Validate user can access to a page with my private link to download my tickets (and the companions' ones)
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Add an invitation Button
        Then I will be navigated to the page with url contains 'createInvit'
        And I should see default email have name 'no-reply@eventwise.ch'
        When I type 'Download Ticket' on object input
        And I select 'phone_number' on Mail Collumn dropdown
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I can add a special link in the emails to access to the download page
        And I click on the Guest Tab button
        And I click on Select All Guest button on Filter row
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Send button
        And I type password on confirm pasword input
        And I click on Send button on confirm modal
        Then I should see the success icon is displayed
        When I click on email item on left sidebar menu
        Then I should see an invitation with name 'Download Ticket' is displayed on Invitaiton Email section
        When I click on Show Button where invitation name 'Download Ticket'
        Then I will be navigated to the page with url contains 'render'
        When I click on render Button
        Then I will be navigated to the page with url contains 'entryTicket'
        When I click on download Button where companion email 'leotest1@gmail.com'
        Then I should see downloaded file with name 'companion-ticket-1.pdf' is downloaded
        When I click on download Button where main guest email 'leotest@gmail.com'
        Then I should see downloaded file with name 'ticket.pdf' is downloaded
        When I click on download all button on download ticket page
        Then I should see downloaded file with name 'ticket.zip' is downloaded

    Scenario: A5.14 - Validate user can add a declination response message
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on the Add a declination message button
        Then I will be navigated to the page with url contains 'declineMessage'
        When I input 'Add declination response message' on content FR input
        And I input 'Add declination response message' on content EN input
        And I input 'Add declination response message' on content DE input
        And I click on the save button on declination message configuration page
        Then I should see 'Your modification have been saved' note is displayed

    Scenario: Validate admin can download excel file in Job tab
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on edit button where Schedule name 'Template Invitation MailMail'
        Then I will be navigated to the page with url contains 'edit'
        And I should see default email have name 'no-reply@eventwise.ch'
        When I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Jobs Tab Button
        And I click on export to XLS button
        Then I should see downloaded file with name "report.xlsx" is downloaded

    Scenario: A5.19, A5.20, A5.27 - Validate user can add schedule job
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Add an invitation Button
        Then I will be navigated to the page with url contains 'createInvit'
        And I should see default email have name 'no-reply@eventwise.ch'
        When I type 'Schedules Job' on object input
        And I select 'phone_number' on Mail Collumn dropdown
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Jobs Tab Button
        When I click on Add Schedule Job button
        And I input '2' day later on Date input on Scheduled the e-mail sending modal
        And I check on All Guest Checkbox
        And I type password on Password input
        And I click on Validate Button
        Then 'Create a schedule job successfully' Message is displayed
        And I should see a schedule job is create on Scheduled jobs section with below information
            | jobName | recipients | planification |
            | Job     | All guest  | 2             |

    Scenario: A5.19, A5.20, A5.27 - Validate user can Edit schedule job
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on edit button where Schedule name 'Schedules Job'
        Then I will be navigated to the page with url contains 'edit'
        And I should see default email have name 'no-reply@eventwise.ch'
        And I click on Save Button
        And I click confirm button on Scheduled Modal
        Then 'Modifications saved' Message is displayed
        When I click on the Jobs Tab Button
        When I click on edit job button
        And I input '4' day later on Date input on Scheduled the e-mail sending modal
        And I check on All Guest Checkbox
        And I type password on Password input
        And I click on Update job button on Schedlue email modal
        Then 'Update a schedule job successfully' Message is displayed
        And I should see a schedule job is create on Scheduled jobs section with below information
            | jobName | recipients | planification |
            | Job     | All guest  | 4             |

    Scenario: A5.19, A5.20, A5.27 - Validate user can Edit schedule job
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on edit button where Schedule name 'Schedules Job'
        Then I will be navigated to the page with url contains 'edit'
        And I should see default email have name 'no-reply@eventwise.ch'
        And I click on Save Button
        And I click confirm button on Scheduled Modal
        Then 'Modifications saved' Message is displayed
        When I click on the Jobs Tab Button
        When I click on edit job button
        And I input '4' day later on Date input on Scheduled the e-mail sending modal
        And I check on Filter Guest Checkbox
        And I select 'Guest' on Type Dropdown
        And I select 'yes' on Invited dropdown
        And I select 'no' on Check-in dropdown
        And I type password on Password input
        And I click on Update job button on Schedlue email modal
        Then 'Update a schedule job successfully' Message is displayed
        And I should see a schedule job is create on Scheduled jobs section with below information
            | jobName | recipients     | planification |
            | Job     | Filtered guest | 4             |

    Scenario: A5.19, A5.20, A5.27 - Validate user can Cancel schedule job
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on edit button where Schedule name 'Schedules Job'
        Then I will be navigated to the page with url contains 'edit'
        And I should see default email have name 'no-reply@eventwise.ch'
        When I click on the Jobs Tab Button
        When I click on the Cancel job button
        Then 'Delete a schedule job successfully' Message is displayed
        When I click on Email Tab button
        And I click on Save Button
        And I click confirm button on Scheduled Modal
        Then 'Modifications saved' Message is displayed

    Scenario: A5.9, A5.10, A5.11- Validate user can add a guest subscribe confirmation message
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Edit en Button on 'Confirmation of registration' field
        Then I will be navigated to the page with url contains 'edit'
        And I should see the email Iframe is displayed
        When I click on Save Button
        Then 'Modifications saved' Message is displayed
        #Add "Manual invoice" link into the content
        When I add "Manual invoice" link into the content
        #Add Merge tag for guest "phone_number"
        And I add merge tag for guest 'phone_number'
        #Add download link for tickets
        And I add download link for tickets
        #Add dynamic content (QR code for input content & session)
        And I add layout with dynamic content
        # #Add image to the email
        # And I drag Image Button to the email content
        # And I click on Browser Button
        # And I select the image file 'bmp-image.bmp'
        And I click on Save Button
        Then 'Modifications saved' Message is displayed

    Scenario: A5.12, A5.13 - Validate user can add a companion subscribe confirmation message
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Edit en Button on 'Confirmation of registration (companions)' field
        Then I will be navigated to the page with url contains 'edit'
        And I should see the email Iframe is displayed
        When I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I add specific text into the content
        And I add download link for tickets
        And I click on Save Button
        Then 'Modifications saved' Message is displayed

    Scenario: Verify the user can delete the event only if no emails were sent to guests
        When I click on event button on the right menu
        And I click on Delete button where event name 'Eventwise Event'
        Then 'You can only delete an event if no emails have been sent to guests. Once emails are sent, deletion is not allowed.' the warning message is displayed


    Scenario: A5.52, A5.53, A5.54, A5.55 Verify the user can able to load and send invitation email template
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Add an invitation Button
        Then I will be navigated to the page with url contains 'createInvit'
        And I should see default email have name 'no-reply@eventwise.ch'
        When I type 'Invitation Default Template' on object input
        And I select 'phone_number' on Mail Collumn dropdown
        And I click on Template button
        And I select 'Invitation Template' on email template dropdown
        And I click on load template button on the email page
        Then 'Email template successfully loaded' Message is displayed
        When I click on the Guest Tab button
        And I click on Select All Guest button on Filter row
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Send button
        And I type password on confirm pasword input
        And I click on Send button on confirm modal
        Then I should see the success icon is displayed
        When I click on email item on left sidebar menu
        Then I should see an invitation with name 'Invitation Default Template' is displayed on Invitaiton Email section

    Scenario: A5.52, A5.53, A5.54, A5.55 Verify the user can able to load and send Registration confirmation template
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Add an invitation Button
        Then I will be navigated to the page with url contains 'createInvit'
        And I should see default email have name 'no-reply@eventwise.ch'
        When I type 'Registration confirmation template' on object input
        And I select 'phone_number' on Mail Collumn dropdown
        And I click on Template button
        And I select 'Registration confirmation template' on email template dropdown
        And I click on load template button on the email page
        Then 'Email template successfully loaded' Message is displayed
        When I click on the Guest Tab button
        And I click on Select All Guest button on Filter row
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Send button
        And I type password on confirm pasword input
        And I click on Send button on confirm modal
        Then I should see the success icon is displayed
        When I click on email item on left sidebar menu
        Then I should see an invitation with name 'Registration confirmation template' is displayed on Invitaiton Email section

    Scenario: A5.56 Verify the user cannot delete 2 defaults template
        When I click on email item on left sidebar menu
        Then I will be navigated to the page with url contains 'email'
        When I click on Add an invitation Button
        Then I will be navigated to the page with url contains 'createInvit'
        And I should see default email have name 'no-reply@eventwise.ch'
        And I click on Template button
        And I select 'Invitation Template' on email template dropdown
        And I click on Delete template button on the email page
        Then 'Cannot delete default template' Message is displayed
        When I select 'Registration confirmation template' on email template dropdown
        And I click on Delete template button on the email page
        Then 'Cannot delete default template' Message is displayed