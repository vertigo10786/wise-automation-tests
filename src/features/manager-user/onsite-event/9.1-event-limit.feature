Feature: Validate Limit Reached when subscribe guest
    Scenario: A7.18, A7.19, A7.20 - Validate that is impossible to subscribe 1 more guest (limit reached)
        When I visit manager minisite page
        And I click on 'SubscribeEn' tab
        And I input on input field with following information
            | firstName | lastName | email                   | company |
            | Admin     | Test     | leoautotest+1@gmail.com | OWT     |
        And I check on the session name 'EventWise' on session field
        And I check on the session name 'DetailTab' on session field
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit manager minisite page
        And I click on 'SubscribeEn' tab
        And I input on input field with following information
            | firstName | lastName | email                   | company |
            | Admin     | Test     | leoautotest+1@gmail.com | OWT     |
        And I check on the session name 'Session' on session field
        And I check on the session name 'DetailTab' on session field
        And I click on validate button on register form
        Then 'Your participation has already been registered, to modify it please use your personal access link' Message is displayed
        When I visit manager minisite page
        And I click on 'SubscribeEn' tab
        And I input on input field with following information
            | firstName | lastName | email                   | company |
            | Admin1    | Test     | leoautotest+2@gmail.com | OWT     |
        And I check on the session name 'Session' on session field
        And I check on the session name 'DetailTab' on session field
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit manager minisite page
        And I click on 'SubscribeEn' tab
        Then 'The guest limit has been reached for this event' The Limit reached alert is visible
        And The Validate Button is disabled