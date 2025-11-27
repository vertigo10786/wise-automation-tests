import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from 'src/pages/advaned-mini-wedsite/guest-companion.page';

Then('I should see Information Tab, Events Tab and Emails Tab is visible', () => {
   guestCompanions.validateDisplayedGuestTab();
});

Then('I should see on firtname input, lastname input, company input, email input displayed on information Tab', () => {
   guestCompanions.validateDisplayGuestInformationTabDetail();
});

Then('The invited Checkbox, check in checkbox is visible', () => {
   guestCompanions.validateDisplayedInformationTabCheckbox();
});

Then('The language dropdown is display with below option', (dataTable: DataTable) => {
   guestCompanions.validateDisplayGuestLanguageDropdown(dataTable);
});

Then('I should see the information Tab displayed with Firtname input, Lastname input, Company input, Email input', () => {
   guestCompanions.validateDisplayedGuestCompanyInformationTab();
});

When('I input on information tab with below field', (dataTable: DataTable) => {
   guestCompanions.inputGuestCompanyInformation(dataTable);
});

Then('The language dropdown is displayed with below option', (dataTable: DataTable) => {
   guestCompanions.validateGuestCompanyLanguageDropdown(dataTable);
});

When('I click on Emails Tab', () => {
   guestCompanions.element.guestEmailTab().click();
});

Then('I should see name Input, Sent At field is visibile', () => {
   guestCompanions.validateEmailTabDetail();
});

Then('I should see status dropdown displayed with below option', (dataTable: DataTable) => {
   guestCompanions.validateEmailLanguageDropdown(dataTable);
});

When('I click on Events Tab', () => {
   guestCompanions.element.guestEventTab().click();
});

Then('I should see a message “This guest exists only in this event” is displayed', () => {
   cy.get('#events').find('p').should('be.visible');
});

When('I click on Guest Button on menu item', () => {
   guestCompanions.element.guestCompanyButton().click();
});

When('I click on action button where guest email {string} on Guest company table', (guestName: string) => {
   cy.wait(1000)
   guestCompanions.element.guestRow().find('[data-cy="email-block"]').contains(guestName).parents('tr').find('button[type="button"]').should('be.visible').realClick();
});

When('I click on edit guest button where guest email {string} on Guest company table', (guestName: string) => {
   guestCompanions.element.guestRow().find('[data-cy="email-block"]').contains(guestName).parents('tr').find('[data-cy="company-guest-edit-button"]').click();
});

When('I click on delete guest button where guest email {string} on Guest company table', (guestName: string) => {
   guestCompanions.element.guestRow().find('[data-cy="email-block"]').contains(guestName).parents('tr').find('[data-cy="company-guest-delete-button"]').should('be.visible').realClick();
});

When('I click on Events Tab on Company Guest section', () => {
   guestCompanions.element.guestCompanyEventTab().click();
});

Then('I should see the Event Participation table is displayed', () => {
   guestCompanions.validateGuestCompanyEventTab();
});
