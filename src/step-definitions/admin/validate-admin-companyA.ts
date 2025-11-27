import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { adminPage } from 'src/pages/Admin/admin.page';
import { loginPage } from 'src/pages/login.page';

When('I click on Users button on left menu sidebar', () => {
  cy.clickElement('[data-cy="user-item"]');
});

When('I click on Add New User button on Users section', () => {
  cy.clickElement('[data-cy="add-user-button"]');
});

When('I input on Create A New User form with following field', (dataTable: DataTable) => {
  adminPage.inputAdminUserInformation(dataTable);
});

When('I choose {string} on Role dropdown', (role: string) => {
  cy.selectItemInDropdown(role, 'select[name="role"]');
});

When('I check on Admin checkbox', () => {
  adminPage.elements.adminCheckbox().check();
});

When('I choose {string} on language dropdown', (language: string) => {
  cy.selectItemInDropdown(language, '#language');
});

Then('I should see {string} note and a new user with name {string} and email {string} is displayed', (note: string, name: string, email: string) => {
  adminPage.validateDisplayedCreatedNewUser(note, name, email);
});

When('I login with a property admin account {string}', (email: string) => {
  loginPage.loginWithAdminAccount(email);
});

When('I login with a manager account {string}', (email: string) => {
  loginPage.loginWithManagerAccount(email);
});

When('I login with a member account {string}', (email: string) => {
  loginPage.loginWithMemberAccount(email);
});

When('I login with a guest advisor account {string}', (email: string) => {
  loginPage.loginWithGuestAdvisorAccout(email);
});

Then('I can able to access to my company', () => {
  adminPage.accessCompany();
});

When('I click on Password Management button', () => {
  adminPage.elements.passwordManagementButton().click({ force: true });
});

When('I input on Reset Password form with following field', (dataTable: DataTable) => {
  adminPage.inputResetPassword(dataTable);
});

When('I click on Save button on reset password form', () => {
  cy.clickElement('[data-cy="save-button"]');
});

When('I login with with a property admin account {string} with new password', (email: string) => {
  loginPage.loginWithNewPassword(email);
});

When('I click on FAQ button on right menu', () => {
  adminPage.elements.faqButton().invoke('removeAttr', 'target').click();
});

When('I click on language button and choose {string} option', (language: string) => {
  adminPage.selectSystemLanguage(language);
});

Then('the Language Dropdown should have value {string}', (language: string) => {
  adminPage.validateDisplayLanguage(language);
});

When('I click on the login button', () => {
  loginPage.elements.submitBtn().click();
});

Then('The Two factor authentication is visibile', () => {
  adminPage.elements.twoFactorAuthentication().should('be.visible');
});

Then('The Two factor authentication is hidden', () => {
  adminPage.elements.twoFactorAuthentication().should('not.exist');
});