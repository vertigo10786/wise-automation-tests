import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { guestStep } from 'src/pages/event/guest-step.page';

When('I click on Back button', () => {
   cy.wait(1000);
   guestStep.element.GuestBackButton().scrollIntoView().find('i').should('have.class', 'glyphicon-arrow-left');
   guestStep.element.GuestBackButton().should('be.visible').should('not.be.disabled').then(($button) => {
      cy.wrap($button).click({ force: true })}).wait(1000);
});

Then('I should see the Back button visible', () => {
   guestStep.element.GuestBackButton().should('be.visible');
});

Then('I should see required field visibile', () => {
   guestStep.validateDisplayedRequiredField();
});

When('I input {string} on Nunber of Place Input', (number: string) => {
   guestStep.element.numberPlaceInput().clear().type(number);
});

When('I input {string} on Max companions per guest input', (guest: string) => {
   guestStep.element.maxCompanioGuestInput().type(guest);
});

When('I check on Enabe support of nominative companions checkbox', () => {
   guestStep.element.enableSupportCheckbox().check();
});

When('I check on Allow guests to modify their registration checkbox', () => {
   guestStep.element.allowModifyCheckbox().check();
});

When('I click on next step button on guest and companions form', () => {
   guestStep.element.guestNextButton().click({ force: true });
});

When('I check on Delegation of registration checkbox', () => {
   guestStep.element.delegationCheckbox().check();
});
When('I uncheck on Delegation of registration checkbox', () => {
   guestStep.element.delegationCheckbox().uncheck();
});
