import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { adminPage } from 'src/pages/Admin/admin.page';

When('I click on OAuth2 Configuration item on left menu sidebar', () => {
  adminPage.elements.oauth2ConfigurationItem().click();
});

When('I click Add OAuth2 Client button', () => {
  adminPage.elements.addClientButton().click();
});

When('I input {string} on Client Name input', (clientName: string) => {
  adminPage.elements.clientNameInput().clear().type(clientName);
});

When('I input {string} on Redirect url', (redirectUrl: string) => {
  adminPage.elements.redirectUrlInput().clear().type(redirectUrl);
});

When('I click on Create OAuth2 Client Button', () => {
  adminPage.elements.clientCreatButton().click();
});

Then('I Should see a client name {string} is displayed on OAuth2 Client table', (clientName: string) => {
  adminPage.elements.clientTable().contains(clientName).should('exist');
});

When('I click on Edit button where client name {string}', (clientName: string) => {
  adminPage.elements.clientTable().contains(clientName).parent().find('[data-cy="edit-client-button"]').click();
});

When('I click on Update OAuth2 Client Button', () => {
  adminPage.elements.clientCreatButton().click();
});

When('I click on delete button where client name {string}', (clientName: string) => {
  adminPage.elements.clientTable().contains(clientName).parent().find('[data-cy="delete-client-button"]').click();
});

Then('I should see client name {string} not exist on OAuth2 Client table', (clientName: string) => {
  adminPage.elements.clientTable().contains(clientName).should('not.exist');
});

When('I click on sso Configuration item on left menu sidebar', () => {
  cy.get('[data-cy="sso-configuration-item"]').click();
});

When('I select {string} on Provider Dropdown', (option: string) => {
  cy.selectItemInDropdown(option, '#provider-type');
});

When('I input {string} on Company SSO ID input', (id: string) => {
  cy.get('[data-cy="company-sso-id-input"]').clear().type(id);
});

When('I input on sso input with following field', (dataTable: DataTable) => {
  dataTable.hashes().forEach((item) => {
    cy.get('[data-cy="clientIdInput"]').clear().type(Cypress.env(item.clientID));
    cy.get('[data-cy="clientSecretInput"]').find('input').clear().type(Cypress.env(item.clientsecret));
    cy.get('[data-cy="sso-url-callback-input"]').clear().type(Cypress.env(item.urlCallback));
  });
});

When('I select {string} on authentification dropdown', (option: string) => {
  cy.get('.select-selected').click();
  cy.get('.select-items').contains(option).click();
});

When('I type {string} on Company SSO ID Input', (id: string) => {
  cy.get('#company_sso_id').type(id);
});
