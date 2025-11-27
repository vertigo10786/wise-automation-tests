import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from 'src/pages/advaned-mini-wedsite/guest-companion.page';
import { workflowApproval } from 'src/pages/event/workflow-approval.page';

When('I click on Delegation Form Tab', () => {
  workflowApproval.element.delegateFormTab().click();
});

When('I check on Delegation subscription checkbox', () => {
  workflowApproval.element.delegateSubscriptionCheckbox().check();
});

When('I click on Workflow Approval item in left sidebar menu', () => {
  workflowApproval.element.workflowApprovalItem().click();
});

When('I select manager with name {string} on manager dropdown', (managerName: string) => {
  workflowApproval.element.managerDropdown().select(managerName);
});

When('I click on the Show button', () => {
  workflowApproval.element.showButton().click();
});

Then('I should see a the guest with email {string} is waiting in the approval workflow list', (guestEmail: string) => {
  workflowApproval.element.pendingTable().contains(guestEmail).should('be.visible');
});

Then('I should see a the guest with email {string} is not exist on the approval workflow list', (email: string) => {
  workflowApproval.element.pendingTable().contains(email).should('not.exist');
});

When('I click on Approval button where guest with email {string}', (guestEmail: string) => {
  workflowApproval.element.pendingTable().contains(guestEmail).parent().find('[data-cy="approval-button"]').click();
});

When('I click on Approval to waitinglist button where guest with email {string}', (guestEmail: string) => {
  workflowApproval.element.pendingTable().contains(guestEmail).parent().find('[data-cy="approval-button"]').click();
});

When('I click Approval All to waitinglist button', () => {
  cy.clickElement('[data-cy="approved-all-to-waitinglist-button"]')
});

Then('The sessiontest1 waitinglist block where where guest email {string} have value {string}', (email: string, value: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .within(() => {
      cy.get('td[data-test^="guest-session-waiting_list"]').eq(1).scrollIntoView().should('contain', value);
    });
});

Then('The sessiontest1 waitinglist block where where companion email {string} have value {string}', (email: string, value: number) => {
  guestCompanions.element
    .companionRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .within(() => {
      cy.get('td[data-test^="guest-session-waiting_list"]').eq(1).scrollIntoView().should('contain', value);
    });
});

Then('I should see the Subscribed checkbox is checked where guest email {string}', (email: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('[data-cy="subscribed-checkbox"]')
    .should('be.checked');
});

Then('I should see the Subscribed checkbox is checked where companion email {string}', (email: string) => {
  guestCompanions.element
    .companionRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('[data-cy="subscribed-checkbox"]')
    .should('be.checked');
});

When('I click on Declined button where guest with email {string}', (guestEmail: string) => {
  workflowApproval.element.pendingTable().contains(guestEmail).parent().find('[data-cy="declined-button"]').click();
});

When('I click on Declined button on warning modal where email {string}', (guestEmail: string) => {
  workflowApproval.element
    .pendingTable()
    .contains(guestEmail)
    .parents('[data-cy="pending-table"]')
    .parent()
    .find('#exampleModal')
    .find('[data-cy="modal-declined-button"]')
    .click({ force: true })
    .wait(1000);
});

Then('I should see the Declined checkbox is checked where guest email {string}', (email: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('[data-cy="declined-checkbox"]')
    .should('be.checked');
});

Then('The approval workflow item not exist on left menu sidebar', () => {
  workflowApproval.element.workflowApprovalItem().should('not.exist');
});

When('I click on Approved All button', () => {
  cy.clickElement('[data-cy="approval-all-button"]  ')
});

When('I check on declined checkbox where guest email {string}', (guestEmail: string) => {
  guestCompanions.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(guestEmail).parents('tr').find('[data-cy="declined-checkbox"]').check();
});

When('I check on subscribe checkbox where guest email {string}', (guestEmail: string) => {
  guestCompanions.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(guestEmail).parents('tr').find('[data-cy="subscribed-checkbox"]').check();
});

When('I uncheck on subscribe checkbox where guest email {string}', (guestEmail: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(guestEmail)
    .parents('tr')
    .find('[data-cy="subscribed-checkbox"]')
    .uncheck()
    .wait(1000);
});

When('I uncheck on subscribe checkbox where companion email {string}', (companionEmail: string) => {
  guestCompanions.element
    .companionRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(companionEmail)
    .parents('tr')
    .find('[data-cy="subscribed-checkbox"]')
    .uncheck();
});
