Feature: Validate user can able to configurate subscribe form
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'manageruser1@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list

    Scenario:A2.24,A2.25,A2.26,A2.27.A2.28.A2.29,A2.30 - Validate Admin User Company can able to configurate subscribe form
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Subcribe Form item on left menu sidebar
        Then I will be navigated to the page with url contains 'subscribeForm/edit'
        #A2.25
        When I check on I acknowledge checkbox
        And I click on confirm button on confirm modal
        #A2.33
        Then I should see Preview Button is visible
        When I click on Edit Setting Button on subscribe form
        And I check on alow Modification of standard fields checkbox
        And I input on the confirmation button text input with following information
            | frText   | deText   | enText   |
            | frSubmit | deSubmit | enSubmit |
        And I input on the Companion input fields with following information
            | frAdditionalSeat    | deAdditionalSeat    | enAdditionalSeat    | frSeatLabel  | enSeatLabel  | deSeatLabel  |
            | fr Companion Number | de Companion Number | en Companion Number | fr-Companion | en-Companion | de-Companion |
        When I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed
        # A2.34, A2.35, A2.36 - Validate configurate companion subscribe form
        And I click on Companion Form Tab
        And I click on single text Button and type 'phone_number' on header input
        Then I should see Preview Button is visible
        When I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed

    Scenario: Verify questtion type on subscribe form
        When I click on Subcribe Form item on left menu sidebar
        Then I will be navigated to the page with url contains 'subscribeForm/edit'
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
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest2@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'leotest2@gmail.com'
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
        And I click on Open button where event name "Manager Onsite Event" on event list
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
        And The Extended Field where guest email 'leotest2@gmail.com' is displayed with below information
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

    Scenario: Verify questtion type on Companion form
        When I click on Subcribe Form item on left menu sidebar
        Then I will be navigated to the page with url contains 'subscribeForm/edit'
        When I click on Companion Form Tab
        And I click on Radio Button and type 'ComRadio' on radio label input on survey section
        And I type 'Radio1' on input option
        And I type 'Radio2' on input option
        And I type 'Radio3' on input option
        And I click on Dropdown Button and type 'ComDropdown' on dropdown label input on survey section
        And I type 'Onsite' on input option
        And I type 'Hybrid' on input option
        And I type 'Survey' on input option
        And I click on Rating Button and type 'ComRating' on rating label input on survey section
        And I click on Ranking Button and type 'ComRanking' on ranking label input on survey section
        And I type 'RankingA' on input option
        And I type 'RankingB' on input option
        And I type 'RankingC' on input option
        And I click on Checkbox Button and type 'ComCheckbox' on checkbox label input on survey section
        And I type 'CheckboxA' on input option
        And I type 'CheckboxB' on input option
        And I type 'CheckboxC' on input option
        And I click on tagbox Button and type 'Comtagbox' on tagbox label input on survey section
        And I click on boolean Button and type 'Comboolean' on boolean label input on survey section
        And I click on matrix Button and type 'Commatrix' on matrix label input on survey section
        And I type 'BooleanA' on input option
        And I type 'BooleanB' on input option
        And I type 'BooleanC' on input option
        And I click on single text Button and type 'Comsingletext' on single text labet input on survey section
        When I click on Save Button on Subscribe Form page
        Then 'Modifications saved' Message is displayed

        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest2@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'leotest2@gmail.com'
        When I click on Plus button
        And I input on the companion field with following information
            | firstName   | lastName | email                          | company |
            | waitingList | Test     | waitinglist1@cypress.eventwise | OWT     |
        And I click on option 1 input of 'ComRadio' field on Companion Form
        And I check on item input on 'ComCheckbox' field on Companion Form
        And I click on '3' option on 'ComRating' field on Companion Form
        And I drag item 2 option to item1 option on Companion Form
        And I click on 'ComDropdown' dropdown and select first option on Companion Form
        And I click on 'Comtagbox' dropdown and select first and last option on Companion Form
        And I click on 'Comboolean' toogle button on Companion Form
        And I select collumn 1 on first row and collum 2 on second row on 'Commatrix' field on Companion  Form
        And I input 'Survey Chart' on 'Comsingletext' input on Companion  Form
        And I click on validate button on register form
        Then I should see a complete message is displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the new field displayed on Extended fields with below infomation
            | extendedField |
            | ComRadio      |
            | ComDropdown   |
            | ComRating     |
            | ComRanking    |
            | ComCheckbox   |
            | Comtagbox     |
            | Commatrix     |
            | Comboolean    |
            | Comsingletext |
        And The Extended Field Companion where companion email 'waitinglist1@cypress.eventwise' is displayed with below information
            | extendedField                                       |
            | Radio1                                              |
            | Onsite                                              |
            | 3                                                   |
            | [ "RankingB", "RankingA", "RankingC", "RankingC1" ] |
            | [ "CheckboxA" ]                                     |
            | [ "Item 1", "Item 3" ]                              |
            | { "Row 1": "BooleanA", "Row 2": "BooleanB" }        |
            | false                                               |
            | Survey Chart                                        |