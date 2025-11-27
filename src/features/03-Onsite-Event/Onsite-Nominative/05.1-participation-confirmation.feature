@skip
Feature: Validate Participation Confirmation feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'
        And I click on Open button where event name "Eventwise Event" on event list

    Scenario: A13.1 - Validate warning message and disabled send button on Participation Confirmation
        When I click on the Participation Confirmation button
        Then 'Warning - No Template has been created or selected for this event.' the warning message is displayed
        And the Send button should be disabled

    Scenario: A13.2 - Validate that the Guests tab only displays subscribed guests and companions and check-in
        When I click on Guest and Companions item on left sidebar menu
        And I check the Check-in checkbox for the email 'leotest@gmail.com'
        Then the Check-in checkbox where guest email 'leotest@gmail.com' should be checked
        When I click on the Participation Confirmation button
        And I click on the Guest Tab button
        Then I should see the email 'leotest@gmail.com' displayed

    Scenario: A13.3 - Validate the user can configure the email with special link and send email
        When I click on the Participation Confirmation button
        When I type 'Participation Confirmation' on object input
        And I select 'phone_number' on Mail Collumn dropdown
        When I Add participation confirmation link
        And I click on the Guest Tab button
        And I click on Select All Guest button on Filter row
        And I click on Save Button
        Then 'Modifications saved' Message is displayed
        When I click on the Send button
        And I type password on confirm pasword input
        And I click on Send button on confirm modal
        Then I should see the success icon is displayed

    Scenario: A13.4 - Validate the user can send a schedule email with All Guest
        When I click on the Participation Confirmation button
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

    Scenario: A13.5 - Validate the user can send a schedule email with Filtered Guest
        When I click on the Participation Confirmation button
        When I click on the Jobs Tab Button
        When I click on Add Schedule Job button
        And I input '4' day later on Date input on Scheduled the e-mail sending modal
        And I check on Filter Guest Checkbox
        And I select 'Guest' on Type Dropdown
        And I select 'yes' on Invited dropdown
        And I type password on Password input
        And I click on Validate Button
        Then 'Create a schedule job successfully' Message is displayed
        And I should see a schedule job is create on Scheduled jobs section with below information
            | jobName | recipients     | planification |
            | Job     | Filtered guest | 4             |