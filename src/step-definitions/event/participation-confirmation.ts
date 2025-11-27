import { Then, When } from "@badeball/cypress-cucumber-preprocessor";

When('I click on the Participation Confirmation button', () => {
    cy.clickElement('[data-cy="participation-confirmation-item"]');
});

When('I check the Check-in checkbox for the email {string}', (email: string) => {
    cy.contains('[data-cy="guest-row"]', email).find('[data-test="guest-checkbox-checkin"]').check();
});

Then('the Check-in checkbox where guest email {string} should be checked', (email: string) => {
    cy.contains('[data-cy="guest-row"]', email).find('[data-test="guest-checkbox-checkin"]').should('be.checked');
});

Then('I should see the email {string} displayed', (email: string) => {
    cy.get('[data-cy="guest-standard-field-email"]').should('contain.text', email);
});

Then('the Send button should be disabled', () => {
    cy.get('[data-cy="sent-button"]').should('be.disabled');
});
