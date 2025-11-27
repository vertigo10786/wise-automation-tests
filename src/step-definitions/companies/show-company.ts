import { DataTable, Given, Then } from '@badeball/cypress-cucumber-preprocessor';
import { companiesPage } from 'src/pages/companies.page';

Given('I click Shows button where company name {string}', (companyName: string) => {
  companiesPage.elements.companiesTable().contains(companyName).parent().find('[data-cy="show-company-button"]').click()
})

Then('I should see the company information is displayed with following field', (dataTable: DataTable) => {
  companiesPage.validateShowCompanyDetail(dataTable)
})