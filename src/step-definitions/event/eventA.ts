import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { eventA } from 'src/pages/event/eventA.page';

When('I click on event button on the right menu', () => {
  eventA.elements.eventButton().click();
});

When('I click on Add Event button', () => {
  eventA.elements.addEventButton().click();
});

Then('I should see the event types is displayed on event type form', () => {
  eventA.validateDisplayedEventType();
});

When('I select Onsite event type', () => {
  eventA.elements.onsiteEvent().click().click();
});

When('I click on next button on type of event form', () => {
  eventA.elements.nextButton().click({ force: true });
});

Then('I should see the required field include Name field, Address field, Type field, Start date field, End date field are displayed', () => {
  eventA.validateDisplayedRequiredField();
});

Then('I should see the required fields are displayed', () => {
  eventA.validateRequiredField();
});

Then('I should see laguagues field visibile with 3 languages', () => {
  eventA.validateDisplayedLanquageField();
});
When('I check "de" language checkbox', () => {
  eventA.elements.deLanguageCheckbox().check();
});

Then('I should see a name input and a description input with label "de" is displayed', () => {
  eventA.validateDisplayedDeInput();
});

When('I check "en" language checkbox', () => {
  eventA.elements.enLanguageCheckbox().check();
});

When('I check "it" language checkbox', () => {
  eventA.elements.itLanguageCheckbox().check();
});

Then('I should see the a name input and a description input with label "en" is displayed', () => {
  eventA.validateDisplayedEnInput();
});

When('I uncheck "de" language checkbox', () => {
  eventA.elements.deLanguageCheckbox().uncheck();
});

Then('I should see a name input and a description input with label "de" is hidden', () => {
  eventA.validateHiddenDeLanguageInput();
});

When('I uncheck "en" language checkbox', () => {
  eventA.elements.enLanguageCheckbox().uncheck();
});

When('I uncheck "fr" language checkbox', () => {
  eventA.elements.frLanguageCheckbox().uncheck();
});

Then('I should see a name input and a description input with label "en" is hidden', () => {
  eventA.validateHiddenEnLanguageInput();
});

When('I input on the fields of General information with below information', (dataTable: DataTable) => {
  eventA.inputInformationInputField(dataTable);
});

When('I input on the General information fields with below information', (dataTable: DataTable) => {
  eventA.inputSimpleInformationInputField(dataTable);
});

When('I select {string} on Type Dropdown', (option: string) => {
  eventA.selectOptionTypeDropdown(option);
});

When('I input subscription Dealine as {string} day later', (deadline: number) => {
  eventA.inputSubscriptionDeadlineDate(deadline);
});

When('I input subscription time as {string}', (time: string) => {
  eventA.inputSubscriptionDeadlineTime(time);
});

When('I input unsubscription Dealine as {string} day later', (deadline: number) => {
  eventA.inputUnsubscriptionDeadlineDate(deadline);
});

When('I input unsubscription time as {string}', (time: string) => {
  eventA.inputUnsubscriptionDeadlineTime(time);
});

Then('I should see a error message displayed below unsubcription deadline field', () => {
  eventA.elements.errorMessage().should('be.visible');
});

Then('The error message should not be displayed', () => {
  eventA.elements.errorMessage().should('not.exist');
});

When('I check on Allow Guest Categories', () => {
  eventA.elements.guestCategoriesCheckbox().should('be.visible').check();
});

When('I click on add guest categories button', () => {
  eventA.elements.addGuestCategoriesButton().should('be.visible').click();
});

When('I input {string} on guest categories input', (categoriesName: string) => {
  eventA.elements.guestCategoriesInput().click().type(`${categoriesName}{enter}`);
});

When('I input {string} on new guest categories input', (categoriesName: string) => {
  eventA.elements.guestCategoriesInput().last().click().type(`${categoriesName}{enter}`);
});

Then('I should see a new categories with name {string} is created', (categoriesName: string) => {
  eventA.elements.newCreateCategories().contains(categoriesName).should('be.visible');
});

When('I check on Event Public checkbox', () => {
  eventA.elements.eventPublicCheckbox().check();
});

When('I click on Next Step Button', () => {
  eventA.elements.nextStepButton().click();
});

When('I select Hybrid event type', () => {
  eventA.elements.hybridEvent().click().click();
});

When('I choose {string} on Moderator dropdown', (admin: string) => {
  eventA.elements.moderatorDropdown().select(1);
});

When('I select Virtual event type', () => {
  eventA.elements.virtualEvent().click();
});

When('I check on Workflow Approval checkbox', () => {
  eventA.elements.WorkflowApprovalCheckbox().check();
});

When('I check on Notification Manager checkbox', () => {
  eventA.elements.notificationManagerCheckbox().check();
});

Then('{string} notification message is displayed', (message: string) => {
  eventA.elements.notificationMessage().should('contain', message);
});

Then('The Limit reached alert is not exist', () => {
  eventA.elements.limitReachedMessage().should('not.exist');
});

Then('{string} The Limit reached alert is visible', (message: string) => {
  eventA.elements.limitReachedMessage().should('contain', message);
});

When('I click on Online input', () => {
  eventA.elements.onlineInput().click();
});

When('I input {string} on Company Input', (companyName: string) => {
  eventA.elements.onlineCompanyInput().type(companyName);
});

When('I input {string} on postal address', (address: string) => {
  eventA.elements.postalAddressInput().type(address);
});

When('I active Advance mode', () => {
  eventA.activeAdvanceMode();
});

When('I active minisite simple mode', () => {
  eventA.activeSimpleMode();
});

When('I click the {string} Button on the toogle', (type: string) => {
  eventA.elements.waitinglistToogle().contains(type).click();
  eventA.elements.waitinglistToogle().contains(type).should('have.class', 'btn-primary active');
});

Then('I should see the Dropdown Manager is visible', () => {
  eventA.elements.managerDropdown().should('be.visible');
});

When('I select {string} on Dropdown manager', (manager: string) => {
  cy.selectItemInDropdown(manager, '[data-cy="manager-dropdown"]');
});

Then('I navigate to General Form', () => {
  cy.get('#2').find('div').should('have.class', 'text-muted');
});

Then('I navigate to Guest Form', () => {
  cy.get('#3').find('div').should('have.class', 'text-muted');
});

Then('I navigate to Minisite Form', () => {
  cy.get('#7').find('div').should('have.class', 'text-muted');
});

Then('I navigate to Option Form', () => {
  cy.get('#8').find('div').should('have.class', 'text-muted');
});

Then('I navigate to Summary Form', () => {
  cy.get('#9').find('div').should('have.class', 'text-muted');
});

When('I input the company time with below information',(dataTable: DataTable) => {
  eventA.inputCompanyTimeField(dataTable);
  });