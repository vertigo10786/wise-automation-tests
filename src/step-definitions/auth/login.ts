import { DataTable, Given, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { loginPage } from '/./Users/admin/pp-testcase/src/pages/login.page';
let generatedUrl = "";

Given('I visit Eventwise website', () => {
  cy.visit(Cypress.env('baseUrl'));
});

Then('The Correct version is deployed', () => {
  cy.get('li.version').should('contain.text', 'Version 3.6.2');
});

When('I login with the manager account {string}', (email: string) => {
  cy.get('input#email').type(email);
  cy.get('input#password').type('Abc@1234');
  cy.get('[data-cy="btn-login"]').click();
});

Then('I will be redirected to the event page successfully', () => {
  cy.url().should('include', '/events');
});

When('I check on Recapcha checkbox', () => {
  cy.get('div.form-group').last().find('input[type="checkbox"]').check({ force: true });
});

When('I login by super admin account', () => {
  loginPage.login(Cypress.env('superAdminUsername'), Cypress.env('superAdminPassword'));
});

When('I select {string} language on login page', (language: string) => {
  loginPage.selectLanguageOnLoginPage(language);
});

Then('Google map is displayed in dashboard of the event', () => {
  cy.get('iframe')
    .should('have.attr', 'src')
    .and('include', 'https://www.google.com/maps/embed')
})

Then('The Recaptcha is displayed in Subscribe Form', () => {
  cy.get('iframe[title="reCAPTCHA"]').should('be.visible');
});

Then('The email is sent successfully via the default EventWise mail', () => {
  cy.wait(7000)
  cy.get('div.left-job-part').find('i').should('have.class', 'text-success');
})

When("I input the generated access url into Access Url input", () => {
  const random = Math.floor(Math.random() * 100000);
  generatedUrl = `managerminiwebsite-${random}`;
  cy.get('[data-cy="access-url-input"]').clear().type(generatedUrl);
});

Then("I should see a minisite is created with the correct information", (table: DataTable) => {
  const languages = table.raw().slice(1).map((r) => r[2]); // column language

  languages.forEach((lang) => {
    cy.contains(`https://${generatedUrl}.eventwisepp.ch/-/${lang}`)
      .should("exist");

    cy.contains("Public").should("exist");
    cy.contains("0").should("exist");
  });
});

Then('The survey form is displayed', () => {
  cy.wait(1000)
  cy.get('div#app-survey-form-edit').should('be.visible');
});

When("I select {string} on Sending Address dropdown", (email: string) => {
  cy.get('[data-cy="sending-address-input"]').select(email);
});