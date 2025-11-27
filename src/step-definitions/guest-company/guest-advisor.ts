import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from 'src/pages/advaned-mini-wedsite/guest-companion.page';
import { guestAdvisor } from 'src/pages/company-guest/guest-advisor.page';

When('I click on Guest Advisor dropdown', () => {
  guestAdvisor.element.guestAdvisorDropdown().realClick();
});

When('I check on checkbox where email {string} on guest advisor table', (email: string) => {
  guestAdvisor.element.guestAdvisorEmailBlock().contains(email).parent().find('[data-cy="select-guest_advisor-checkbox"]').check();
});

When('I uncheck on checkbox where email {string} on guest advisor table', (email: string) => {
  guestAdvisor.element.guestAdvisorEmailBlock().contains(email).parent().find('[data-cy="select-guest_advisor-checkbox"]').uncheck();
});

When('I click on Save button on guest advisor modal', () => {
  guestAdvisor.element.advisorSaveButton().click();
});

Then('The guest advisor email {string} is removed where guest company email {string}', (advisorEmail: string, guestEmail: string) => {
  guestCompanions.element.guestRow().find('[data-cy="email-block"]').contains(guestEmail).parent().find('[data-cy="advisor-email-block"] span').should('not.contain', advisorEmail);
});

Then('The guest Advisor email {string} is linked to guest email {string}', (advisorEmail: string, guestEmail: string) => {
  guestAdvisor.validateAdvisorLinkGuest(advisorEmail, guestEmail);
});

Then('The guest advisor email is linked to guest with below information', (dataTable: DataTable) => {
  guestAdvisor.validateImportedGuestLinkToAdvisor(dataTable);
});

Then('The event {string} should have only Open button', (eventName: string) => {
  guestAdvisor.validateAdvisorViewEventList(eventName);
});

Then('The guest email {string} will be linked to guest Advisor {string}', (guestEmai: string, advisorEmail: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(guestEmai)
    .parents('tr')
    .find('td[data-test="guest-guest_advisor_email"]')
    .then(() => {
      cy.contains(advisorEmail).should('exist');
    });
});
