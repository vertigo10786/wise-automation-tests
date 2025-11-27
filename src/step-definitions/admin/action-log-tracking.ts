import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { companiesPage } from 'src/pages/companies.page';

Then('I should see the Logs Item is visible on left menubar', () => {
  companiesPage.elements.logItem().should('be.visible');
});

When('I click on the logs item', () => {
  cy.clickElement('[data-cy="log-item"]');
});

Then('The list of log categories are displayed', () => {
  companiesPage.validateDisplayLogCategories();
});

When('I click on User Button', () => {
  cy.clickElement('[data-cy="user-logs-button"]')
});

When('I click on Group Log Button', () => {
  cy.clickElement('[data-cy="group-logs-button"]')
});

When('I click on Setings Log Button', () => {
  cy.clickElement('[data-cy="setting-logs-button"]')
});

When('I click on event Log Button', () => {
  cy.clickElement('[data-cy="event-logs-button"]')
});

When('I click on Import Log Button', () => {
  cy.clickElement('[data-cy="import-logs-button"]')
});

When('I click on the company logs item', () => {
  cy.clickElement('[data-cy="logs"]')
});
