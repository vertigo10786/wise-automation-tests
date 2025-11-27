Feature: Validate Registration Delegation / Approval Workflow feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a manager account 'manageruser1@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Manager Virtual Event" on event list

    Scenario: Verify Delegate Form
        When I click on Subcribe Form item on left menu sidebar
        And I click on Delegation Form Tab
        And I click on Radio Button and type 'Radio' on radio label input on survey section
        And I type 'Radio1' on input option
        And I type 'Radio2' on input option
        And I type 'Radio3' on input option
        And I click on Dropdown Button and type 'Dropdown' on dropdown label input on survey section
        And I type 'Onsite' on input option
        And I type 'Hybrid' on input option
        And I type 'Survey' on input option
        And I click on Rating Button and type 'Rating' on rating label input on survey section
        And I click on Ranking Button and type 'Ranking' on ranking label input on survey section
        And I type 'RankingA' on input option
        And I type 'RankingB' on input option
        And I type 'RankingC' on input option
        And I click on Checkbox Button and type 'Checkbox' on checkbox label input on survey section
        And I type 'CheckboxA' on input option
        And I type 'CheckboxB' on input option
        And I type 'CheckboxC' on input option
        And I click on tagbox Button and type 'tagbox' on tagbox label input on survey section
        And I click on boolean Button and type 'boolean' on boolean label input on survey section
        And I click on matrix Button and type 'matrix' on matrix label input on survey section
        And I type 'BooleanA' on input option
        And I type 'BooleanB' on input option
        And I type 'BooleanC' on input option
        And I click on single text Button and type 'single text' on single text labet input on survey section
        When I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'delegateguest@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'delegateguest@gmail.com'
        And I check on Delegation subscription checkbox
        And I input on delegate input field with following information
            | firstName | lastName | email                  | company |
            | delegate  | guest    | delegateform@gmail.com | EW      |
        And I click on option 1 input of 'Radio' field on Companion Form
        And I check on item input on 'Checkbox' field on Companion Form
        And I click on '3' option on 'Rating' field on Companion Form
        And I drag item 2 option to item1 option on Companion Form
        And I click on 'Dropdown' dropdown and select first option on Companion Form
        And I click on 'tagbox' dropdown and select first and last option on Companion Form
        And I click on 'boolean' toogle button on Companion Form
        And I select collumn 1 on first row and collum 2 on second row on 'matrix' field on Companion  Form
        And I input 'Survey Chart' on 'single text' input on Companion  Form
        And I click on validate button on register form
        Then I should see a complete message is displayed

        When I visit Eventwise website
        And I click on Open button where event name "Manager Virtual Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the new field displayed on Extended fields with below infomation
            | extendedField |
            | Radio         |
            | Dropdown      |
            | Rating        |
            | Ranking       |
            | Checkbox      |
            | tagbox        |
            | matrix        |
            | boolean       |
            | single text   |
        And The Delegate form where guest email 'delegateform@gmail.com' is displayed with below information
            | extendedField                                       |
            | Radio1                                              |
            | Onsite                                              |
            | 3                                                   |
            | [ "RankingB", "RankingA", "RankingC", "RankingC1" ] |
            | [ "CheckboxA" ]                                     |
            | [ "Item 1", "Item 3" ]                              |
            | "Row 1": "BooleanA", "Row 2": "BooleanB"            |
            | false                                               |
            | Survey Chart                                        |
