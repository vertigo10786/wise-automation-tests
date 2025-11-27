Feature: Validate anyone can acces to minisite
    Scenario: A2.35,A2.36,A2.37,A2.38,A2.39,A2.40 - Validate anyone can able to access to minisite
        When I visit manager minisite page
        Then I should see 'Content' Tab, 'SubscribeEn' tab and 'Survey' Tab is displayed
        When I click on Language Dropdown and choose 'de' option
        Then I should see 'Content' Tab, 'SubscribeDe' tab and 'Survey' Tab is displayed
        When I click on 'SubscribeDe' tab
        Then I should see Subscribe form button have name 'deSubmit'
        And The Companion field should have title name 'de Companion Number'
        When I click on Plus button
        Then I should see the first Companion Label have name 'de-Companion 1'
        When I click on Language Dropdown and choose 'en' option
        Then I should see 'Content' Tab, 'SubscribeEn' tab and 'Survey' Tab is displayed
        When I click on 'SubscribeEn' tab
        Then I should see Subscribe form button have name 'enSubmit'
        And The Companion field should have title name 'en Companion Number'
        When I click on Plus button
        Then I should see the first Companion Label have name 'en-Companion 1'
        When I click on Language Dropdown and choose 'fr' option
        Then I should see 'Content' Tab, 'SubscribeFr' tab and 'Survey' Tab is displayed
        When I click on 'SubscribeFr' tab
        Then I should see Subscribe form button have name 'frSubmit'
        And The Companion field should have title name 'fr Companion Number'
        When I click on Plus button
        Then I should see the first Companion Label have name 'fr-Companion 1'