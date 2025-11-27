import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { adminPage } from 'src/pages/Admin/admin.page';

When('I click on SMTP Configuration item on left menu sidebar', () => {
   adminPage.elements.smtpConfigurationItem().first().click();
});

When('I click on 2FA Configarution item', () => {
   adminPage.elements.twoFAConfigurationItem().click();
})

When('I click on Microsoft Office 365 input', () => {
   adminPage.elements.ms365Input().check();
});

When('I input {string} on name address input', (email: string) => {
   adminPage.elements.emailInput().clear().type(email);
});

When('I input {string} on tenantID input', (id: string) => {
   adminPage.elements.tenantInput().clear().type(id);
});

When('I input {string} on clientID input', (id: string) => {
   adminPage.elements.clientInput().clear().type(id);
});

When('I input {string} on client secret input', (id: string) => {
   adminPage.elements.clientSecretInput().clear().type(id);
});
When('I click on Update button on configuration page', () => {
   adminPage.elements.updateButton().click();
});

When('I check on SMTP input', () => {
   adminPage.elements.smtpInput().check();
});

When('I input on smtp input fields with following fields', (dataTable: DataTable) => {
   adminPage.inputSmtpInput(dataTable);
});

When('I click on field button on left menu sidebar', () => {
   cy.clickElement('[data-cy="field-configuration-item"]')
});

Then('the {string} input, {string} input, {string} input should be disabled', (input1: string, input2: string, input3: string) => {
   cy.get(`input[value="${input1}"]`).should('be.disabled');
   cy.get(`input[value="${input2}"]`).should('be.disabled');
   cy.get(`input[value="${input3}"]`).should('be.disabled');
});

When('I click Add Button on field page', () => {
   cy.clickElement('[data-cy="add-button"]')
});