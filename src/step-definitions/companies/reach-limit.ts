import { Then, When } from "@badeball/cypress-cucumber-preprocessor"
import { companiesPage } from "src/pages/companies.page"

Then('The limit reached modal is displayed', () => {
    companiesPage.elements.limitReachedModal().should('be.visible')
})

When('I input {string} on limit reached input', (limitNumber: string) => {
    companiesPage.elements.limitEventInput().clear().type(limitNumber)
})

Then('The 2FA is set as "Yes" by default',() => {
    companiesPage.elements.enable2faInput().should('be.checked')
})

When('I click on "Yes" Input on Two-factor authentication field', () => {
    companiesPage.elements.enable2faInput().click()
})

When('I click on "No" Input on Two-factor authentication field', () => {
    companiesPage.elements.disable2faInput().click()
})

Then('I should see the Events Block of company {string} have value {string}', (companyName: string, countEvent: string) => {
    companiesPage.elements.companiesTable().contains(companyName).parent().find('[data-cy="limit-number-block"]').should('contain', countEvent)
})

When('I click on Decline button on Two-Factor Authentication modal', () => {
    companiesPage.elements.declineButton().click()
})