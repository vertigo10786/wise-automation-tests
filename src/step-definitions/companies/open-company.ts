import { Given, Then } from "@badeball/cypress-cucumber-preprocessor"
import { companiesPage } from "src/pages/companies.page"

Given('I click on the open button where company name {string}', (companyName: string) => {
    companiesPage.elements.companiesTable().contains(companyName).parent().find('[data-cy="open-company-button"]').then(($btn) => {
        cy.wrap($btn).click();
    })
})