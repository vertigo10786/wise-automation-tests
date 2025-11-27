import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { minisiteStep } from 'src/pages/event/minisite-step';

Then('I should see Paid Ticket checkbox is disabled', () => {
  minisiteStep.elements.paidTicketCheckbox().should('be.disabled');
});

Then('I should see Paid Ticket checkbox is enabled', () => {
  minisiteStep.elements.paidTicketCheckbox().should('not.be.disabled');
});

When('I check on paid ticket checkbox', () => {
  minisiteStep.elements.paidTicketCheckbox().check();
});

Then('I should see payment field and ticket price field are visibile', () => {
  minisiteStep.validateRequiredField();
});

When('I click on Manual by invoice input', () => {
  minisiteStep.elements.manualInvoiceInput().click();
});

Then('I should see required filed visibile on Invoice Address field', () => {
  minisiteStep.validateInvoiceAddressRequiredField();
});

When('I input on Invoice Address section with following field', (dataTable: DataTable) => {
  minisiteStep.inputInvoiceAddressInformation(dataTable);
});

When('I choose country is {string}', (country: string) => {
  // cy.selectItemInDropdown(country, '[data-cy="country-dropdown"]');
  minisiteStep.elements.countryDropdown().select(0);
});

When('I input {string} on Ticket Price input', (number: string) => {
  minisiteStep.elements.ticketPriceInput().type(number);
});

When('I choose {string} on Curreny dropdown', (currency: string) => {
  cy.selectItemInDropdown(currency, '[data-cy="currency-dropdown"]');
});

When('I click on Next button on Minisite form', () => {
  minisiteStep.elements.minisiteNextButton().click({ force: true });
});

When('I input on contact information form with below field', (dataTable: DataTable) => {
  minisiteStep.inputContactInformation(dataTable);
});

When('I click on the Next button on contact information form', () => {
  minisiteStep.elements.contactNextStepButton().click({ force: true });
});

Then('I should see Paid Ticket field have value {string}', (value: string) => {
  minisiteStep.elements.paidTicketField().should('contain', value);
});

Then('I should see the summary of event name {string} is displayed with following field', (eventName: string, dataTable: DataTable) => {
  minisiteStep.validateDisplayedSumarryEvent(eventName, dataTable);
});

Then('I see the summary information with below field', (dataTable: DataTable) => {
  minisiteStep.validateDisplayedSummaryEventInformation(dataTable);
});

Then('The event time is displayed with below field', (dataTable: DataTable) => {
  minisiteStep.validateDisplaSummaryEventTime(dataTable);
});

When('I click on create new event Button', () => {
  minisiteStep.elements.createEventButton().click();
});

Then('I see a new event with name {string} is created with following field', (eventName: string, dataTable: DataTable) => {
  minisiteStep.validateSuccessCreateEvent(eventName, dataTable);
});

Then('I see a new event with name {string} is created', (eventName: string) => {
  minisiteStep.elements.successEventLabel().should('contain', eventName);
});

When('I click on Cancel Button on the geneal information form', () => {
  minisiteStep.elements.generalCancelButton().click();
});

When('I click on confirm button on confirm modal', () => {
  minisiteStep.elements.confirmModalButton().click()
});

Then('I should see the event name {string} not exist on event list', (eventName: string) => {
  minisiteStep.elements.eventListSection().contains(eventName).should('not.exist');
});

When('I click on Cancel Button on the guest and companions form', () => {
  minisiteStep.elements.guestCancelButton().click();
});

When('I click on Cancel Button on the minisite form', () => {
  minisiteStep.elements.minisiteCancelButton().click();
});

When('I click on Cancel button on the organizer form', () => {
  minisiteStep.elements.organizerCancelButton().click();
});

When('I click on Cancel button on the summary form', () => {
  minisiteStep.elements.summaryCancelButton().click();
});

When('I select {string} group', (group: string) => {
  minisiteStep.elements.groupDropown().select(group);
});

When('I select {string} on categories dropdown', (categories: string) => {
  cy.selectItemInDropdown(categories, 'select.multiple');
});

When('I check on I acknowledge checkbox', () => {
  minisiteStep.elements.acknowledgeCheckbox().find('input[type="checkbox"]').check();
});

Then('I should see the contact input field is visibile', () => {
  minisiteStep.validateDisplayContactInputField();
});

Then('{string} The error Message is displayed', (message: string) => {
  minisiteStep.elements.groupDropown().parent().find('span.error').contains(message).should('be.visible');
});
