import { Then, When } from "@badeball/cypress-cucumber-preprocessor"
import { companiesPage } from "src/pages/companies.page"

When('I click on the Check In item on the menu item bar', () => {
    companiesPage.elements.checkInButton().find('a').invoke('removeAttr', 'target').realClick()
})

When('I click on Account item on right menu', () => {
    companiesPage.clickAccountMenuButton()
})

When('I click on the Log out button', () => {
    companiesPage.clickLogoutButton()
})

Then('I will be navigated to login page', () => {
    companiesPage.checkPageNavigation('/')
})