import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import dayjs from 'dayjs';
import { companiesPage } from 'src/pages/companies.page';
const day = dayjs().format('MMM-DD');

When('I click on the delete button where company name {string}', (companyName: string) => {
  companiesPage.elements.companiesTable().contains(`${companyName}${day}`).parent().find('[data-cy="delete-company-button"]').click();
});

When('I click on the Confirm button on window popup', () => {
  companiesPage.clickConfirmButton();
});

Then('The company with name {string} not exist on table board', (companyName: string) => {
  companiesPage.elements.companiesTable().contains(`${companyName}${day}`).should('not.exist');
});

When('I click on Companies item on left sidebar menu', () => {
  companiesPage.elements.companiesItem().click();
});
