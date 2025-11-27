import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { adminPage } from 'src/pages/Admin/admin.page';

When('I click on Admin item on the left menu sidebar', () => {
  cy.clickElement('[data-cy="admin-item"]');
});

Then('I should see a admin list is displayed with following field', (dataTable: DataTable) => {
  adminPage.validateDisplayedAdminList(dataTable);
});

When('I click on Add button on Admin page', () => {
  cy.clickElement('[data-cy="add-admin-user-button"]');
});

When('I input admin user information with following field', (dataTable: DataTable) => {
  adminPage.inputAdminUserInformation(dataTable);
});

When('I click on create Button on create Admin page', () => {
  cy.clickElement('[data-cy="user-create-edit-button"] button');
});

Then('I should see a new admin user with name {string} is created on Admin Table', (adminName: string) => {
  adminPage.elements.adminList().contains(adminName).should('be.visible');
});

When('I click on Edit button where admin user name {string}', (adminName: string) => {
  adminPage.elements.companyUsersRow().contains(adminName).parent().find('[data-cy="user-edit-button"]').click();
});

When('I click on Edit button where admin name {string}', (name: string) => {
  adminPage.elements.adminList().contains(name).parent().find('a[title="Edit user"]').click();
});

When('I click on Delete button where admin name {string}', (name: string) => {
  adminPage.elements.adminList().contains(name).parent().find('[data-cy="delete-button"]').click();
});

When('I click on Update Button on edit Admin page', () => {
  cy.clickElement('[data-cy="user-create-edit-button"] button');
});

Then('I should see admin user with name {string} is changed to {string}', (adminName: string, changedName: string) => {
  adminPage.validateSuccessEditAdminUser(adminName, changedName);
});

When('I click on Delete button where admin user name {string}', (adminName: string) => {
  adminPage.elements.companyUsersRow().contains(adminName).parent().find('button[title="Delete user"]').click();
});

Then('The admin user with email {string} not exist on admin list', (adminName: string) => {
  adminPage.elements.companyUsersRow().contains(adminName).should('not.exist');
});

Then('The admin user with name {string} is removed on admin list', (adminName: string) => {
  adminPage.elements.adminList().contains(adminName).should('not.exist');
});

When('I click on resend button where admin user email {string}', (adminEmail: string) => {
  cy.get('[data-cy="admin-row"]').contains(adminEmail).parent().find('[data-cy="resend-invitation-button"]').click();
});

Then('The resend invitation where admin email {string} is displayed', (adminEmail: string) => {
  cy.get('[data-cy="user-email-block"]').contains(adminEmail).parent().find('[data-cy="user-resend-invitation-button"]').should('be.visible');
});

Then('The Resend Invitation button where admin email {string} is not exist', (adminEmail: string) => {
  cy.get('[data-cy="user-email-block"]').contains(adminEmail).parent().find('[data-cy="user-resend-invitation-button"]').should('not.exist');
});

When('I click on resend invitation button where admin user email {string}', (adminEmail: string) => {
  cy.get('[data-cy="user-email-block"]').contains(adminEmail).parent().find('[data-cy="user-resend-invitation-button"]').click();
});