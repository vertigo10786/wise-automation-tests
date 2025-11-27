import { DataTable, Given, Then, When } from "@badeball/cypress-cucumber-preprocessor"
import dayjs from "dayjs";
import { companiesPage } from "/Users/admin/pp-testcase/src/pages/companies.page";
const day = dayjs().format('MMM-DD')

Given('I click on the edit button where company name {string}', (companyName: string) => {
    companiesPage.elements.companiesTable().contains(`${companyName}${day}`).parent().find('[data-cy="edit-company-button"]').click()
})

Then('I will be navigated to the page with url contains {string}', (url: string) => {
    companiesPage.navigatePage(url)
})

When('I input company information with the following field', (dataTable: DataTable) => {
    companiesPage.inputCompanyInformtion(dataTable)
})

When('I click on Update Button on Edit Company Page', () => {
    companiesPage.elements.updateButton().click()
})

Then('I should see the company with name {string} is changed to {string}', (name: string, changeName: string) => {
    companiesPage.validateEditCompany(name, changeName)
})

When('I click on Add Company button', () => {
    companiesPage.elements.addCompanyButton().click()
})

When('I click on the Export User button', () => {
    cy.clickElement('[data-cy="export-users-button"]')
})

Then('I should see the company with name {string} visible on company list', (companyName: string) => {
    companiesPage.elements.companiesTable().contains(`${companyName}${day}`).should('exist')
})

When('I click on statistic button', () => {
    companiesPage.elements.statisticsButton().click();
});

Then('The report is displayed with Events statistics, Guest statistics, Groups field', () => {
    companiesPage.validateStatisticsDisplay();
});

When('I click on the Export XLS Format button', () => {
    companiesPage.elements.exportXLSButton().click();
});

Then('The report is downloaded in XLS format', () => {
    companiesPage.validateReportDownload();
});