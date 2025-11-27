Feature: Validate user can able to download preview ticket and upload image
    Background: Access to EventWise app
        Given I visit Eventwise website
        And I login with a property admin account 'adminCompany@cypress.eventwise'

    Scenario: A3.1 - Validate User can able to download preview ticket
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on the Entry Ticket item on left sidebar menu
        Then I will be navigated to the page with url contains 'ticket'
        When I click on Download Ticket button
        And I choose 'en' option on page language dropdown
        Then I should see downloaded file with name "ticket.pdf" is downloaded

    Scenario: A3.2, A3.3, A.37, A3.8 - Validate User can able to upload with all type image kind and create entry ticket
        When I click on event button on the right menu
        And I click on Open button where event name "Eventwise Event" on event list
        And I click on the Entry Ticket item on left sidebar menu
        Then I will be navigated to the page with url contains 'ticket'

        When I upload image file 'cypress/fixture/bmp-image.bmp' by clicking on the choose file button on image upper left side section
        And I upload image file 'cypress/fixture/top-img.png' by clicking on the choose file button on image bottom part section
        And I click on Update ticket button
        Then I should see imported image is displayed on image 1 field and image 2 field

        When I click on delete button on image 1 upper left side field
        And I upload image file 'cypress/fixture/top-img.png' by clicking on the choose file button on image upper left side section
        And I click on delete button on image 1 bottom part field
        And I upload image file 'cypress/fixture/bmp-image.bmp' by clicking on the choose file button on image bottom part section
        And I click on Update ticket button
        Then I should see imported image is displayed on image 1 field and image 2 field

        When I click on delete button on image 1 upper left side field
        And I upload image file 'cypress/fixture/ev-img.jpg' by clicking on the choose file button on image upper left side section
        And I click on delete button on image 1 bottom part field
        And I upload image file 'cypress/fixture/ev-img.jpg' by clicking on the choose file button on image bottom part section
        And I click on Update ticket button
        Then I should see imported image is displayed on image 1 field and image 2 field