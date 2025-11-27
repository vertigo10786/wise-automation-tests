Feature: Verify Guest Survey Feature
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'manageruser1@cypress.eventwise'
        And I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list

    Scenario: B11.1,B11.2, B11.3, B11.6, B11.7, B11.9, B11.24, B11.25 - Guest Survey forrm
        When I click on survey item on left sidebar menu
        And I click on delete button where question 1 field and question 2 field
        And I click on Radio Button and type 'SurveyRadio' on radio label input on survey section
        And I type 'Radio1' on input option
        And I type 'Radio2' on input option
        And I type 'Radio3' on input option
        And I click on Dropdown Button and type 'SurveyDropdown' on dropdown label input on survey section
        And I type 'Onsite' on input option
        And I type 'Hybrid' on input option
        And I type 'Survey' on input option
        And I click on Rating Button and type 'SurveyRating' on rating label input on survey section
        And I click on Ranking Button and type 'SurveyRanking' on ranking label input on survey section
        And I type 'RankingA' on input option
        And I type 'RankingB' on input option
        And I type 'RankingC' on input option
        And I click on Checkbox Button and type 'SurveyCheckbox' on checkbox label input on survey section
        And I type 'CheckboxA' on input option
        And I type 'CheckboxB' on input option
        And I type 'CheckboxC' on input option
        And I click on tagbox Button and type 'Surveytagbox' on tagbox label input on survey section
        And I click on boolean Button and type 'Surveyboolean' on boolean label input on survey section
        And I click on matrix Button and type 'Surveymatrix' on matrix label input on survey section
        And I type 'BooleanA' on input option
        And I type 'BooleanB' on input option
        And I type 'BooleanC' on input option
        And I click on single text Button and type 'Surveysingle text' on single text labet input on survey section
        And I click on Save button on survey form
        Then 'Modifications saved' Message is displayed
        When I click on Preview button
        Then The Validate Button on survey form is not exist
        When I visit Eventwise website
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on survey item on left sidebar menu
        Then I will be navigated to the page with url contains 'result'
        When I click on survey answer tab
        Then I should see the chart download button not exist
        #B11.10,B11.11,B11.12,B11.13,B11.14,B11.14,B11.16,B11.17
        When I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        When I click on action button where guest email 'leotest@gmail.com'
        And I click on access subcribe form button on Guest Action menu where guest email 'leotest@gmail.com'
        And I click on Language Dropdown and choose 'en' option
        And I click on 'Survey' tab
        And I click on option 1 input of 'SurveyRadio' field on Companion Form
        And I check on item input on 'SurveyCheckbox' field on Companion Form
        And I click on '3' option on 'SurveyRating' field on Companion Form
        And I drag item 2 option to item1 option on Companion Form
        And I click on 'SurveyDropdown' dropdown and select first option on Companion Form
        And I click on 'Surveytagbox' dropdown and select first and last option on Companion Form
        And I click on 'Surveyboolean' toogle button on Companion Form
        And I select collumn 1 on first row and collum 2 on second row on 'Surveymatrix' field on Companion  Form
        And I input 'Survey Chart' on 'Surveysingle text' input on Companion  Form
        And I click on Validate Button on survey form
        Then The completing message ís displayed
        When I visit Eventwise website
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on Guest and Companions item on left sidebar menu
        Then I will be navigated to the page with url contains 'guest'
        And I should see the new field displayed on Extended Survey fields with below infomation
            | extendedField     |
            | SurveyRadio       |
            | SurveyDropdown    |
            | SurveyRating      |
            | SurveyRanking     |
            | SurveyCheckbox    |
            | Surveytagbox      |
            | Surveymatrix      |
            | Surveyboolean     |
            | Surveysingle text |
        And The Survey Extended Field where email 'leotest@gmail.com' is displayed with below information
            | Radio1                               |
            | Onsite                               |
            | 3                                    |
            | RankingB,RankingA,RankingC,RankingC1 |
            | CheckboxA                            |
            | Item 1,Item 3                        |
            | false                                |
            | Row 1: BooleanA, Row 2: BooleanB     |
            | Survey Chart                         |
        When I click on survey item on left sidebar menu
        Then I will be navigated to the page with url contains 'result'
        When I click on survey answer tab
        Then I should see 'SurveyRadio' field, 'SurveyDropdown' field, 'Surveyboolean' field will display a pie chart
        And The 'SurveyRating' field display a star rating view
        And The 'SurveyCheckbox' field and 'SurveyRanking' field should have a horizonal bar chart
        And The 'Surveytagbox' field, 'Surveymatrix' field show have a vertical bar chart

    Scenario: B11.8,B11.18 - Guest download survey chart
        When I click on event button on the right menu
        And I click on Open button where event name "Manager Onsite Event" on event list
        And I click on survey item on left sidebar menu
        And I click on survey answer tab
        And I click on chart download button
        And I choose 'EN' on language dropdown on survey page
        Then The downloaded file with name "survey-export-en" is downloaded successful