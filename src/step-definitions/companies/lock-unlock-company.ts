import { Then, When } from "@badeball/cypress-cucumber-preprocessor"
import { companiesPage } from "src/pages/companies.page"

When('I click on the lock button where company name {string}', (companyName: string) => {
    companiesPage.elements.companiesTable().contains(companyName).parent().find('[data-cy="lock-company-button"]').click()
})

Then('I should see the company with name {string} will be locked', (companyName: string) => {
    companiesPage.elements.companiesTable().contains(companyName).parent().find('[data-cy="unlock-company-button"]').should('be.visible')
})

When('I click on the unlock button where company name {string}', (companyName: string) => {
    companiesPage.elements.companiesTable().contains(companyName).parent().find('[data-cy="unlock-company-button"]').click()
})

Then('I should see the company with name {string} will be unlocked', (companyName: string) => {
    companiesPage.elements.companiesTable().contains(companyName).parent().find('[data-cy="lock-company-button"]').should('be.visible')
})