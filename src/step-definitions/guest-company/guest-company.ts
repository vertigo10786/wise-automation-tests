import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from 'src/pages/advaned-mini-wedsite/guest-companion.page';
import { guestCompany } from 'src/pages/company-guest/guest-company.page';

Then('I should see the Guest button on the top menu', () => {
   guestCompany.elemets.guestButton().should('be.visible');
});

When('I click on Guest button on the top menu', () => {
   guestCompany.elemets.guestButton().click();
});

When('I click on upload XLS file button', () => {
   guestCompany.elemets.uploadXlsButton().click();
});

When('I click on the input where guest list name {string}', (name: string) => {
   guestCompany.elemets.listNameInput().contains(name).parent().find('[data-cy="list-name-input"]').click();
});

When('I upload company guest file {string}', (filePath: string) => {
   guestCompany.elemets.uploadXlsButton().selectFile(filePath, { force: true });
});

Then('I should see a company guest list is imported with following informartion', (dataTable: DataTable) => {
   guestCompany.validateImportGuest(dataTable);
});

Then('I should see the Duplicate warning icon is visibile', () => {
   guestCompany.elemets.duplicateWarningIcon().should('be.visible');
});

Then('I should see the Duplicate warning icon is not exist', () => {
   guestCompany.elemets.duplicateWarningIcon().should('not.exist');
});

When('I click on Download XLS format button', () => {
   guestCompany.elemets.downloadXlsButton().click();
});

When('I click on Select Guest in database button', () => {
   guestCompany.elemets.selectGuestInDatabaseButton().click();
});

When('I click on select all guest button', () => {
   guestCompany.elemets.selectAllGuestButton().click();
});

When('I click on the Add button on import guest modal', () => {
   guestCompany.elemets.addButton().click();
});

When('I click on Yes button on warning modal', () => {
   guestCompany.elemets.yesButton().click();
});

When('I click on Delete the guest in this list only button', () => {
   guestCompany.elemets.deleteInListButton().dblclick();
});

When('I click on Delete the guest all events button', () => {
   guestCompany.elemets.deleteInEventButton().click();
});

When('I click on Update button on information tab', () => {
   guestCompany.elemets.updateButton().click();
});

When('I click on Delete All button', () => {
   cy.wait(1000)
   guestCompany.elemets.deleteAllButton().should('be.visible').should('not.be.disabled').click({ force: true });
});

When('I click on Delete all guests in this list only Button', () => {
   guestCompany.elemets.deleteAllInListButton().click();
});

When('I click on Delete all guest in all events Button', () => {
   guestCompany.elemets.deleteAllInEventButton().click();
});

When('I click on Guest list item on left sidebar', () => {
   guestCompany.elemets.guestListItem().click();
});

When('I click on Add list button', () => {
   guestCompany.elemets.addListButton().click({ force: true });
});

When('I input {string} on guest name input', (name: string) => {
   guestCompany.elemets.nameInput().clear().type(name);
});

When('I click on create new list button', () => {
   guestCompany.elemets.createListButton().click();
});

Then('A new guest list with name {string} is created', (name: string) => {
   guestCompany.elemets.guestListName().contains(name).should('be.visible');
});

When('I click on edit button where guest list name {string}', (name: string) => {
   guestCompany.elemets.guestListName().contains(name).parent().parent().find('[data-cy="guest-list-edit-button"]').click();
});

When('I click on update button', () => {
   guestCompany.elemets.createListButton().click();
});

Then('I should see the guest list with name {string} have edit to {string} successful', (name: string, updateName: string) => {
   guestCompany.elemets.guestListName().contains(name).should('not.exist');
   guestCompany.elemets.guestListName().contains(updateName).should('exist');
});

When('I click on delete button where guest list name {string}', (name: string) => {
   guestCompany.elemets.guestListName().contains(name).parent().parent().find('[data-cy="guest-list-delete-button"]').click();
});

Then('I should see the guest list with name {string} is removed', (name: string) => {
   guestCompany.elemets.guestListName().contains(name).should('not.exist');
});

When('I click on Transfer Guest button', () => {
   guestCompany.elemets.transferGuestButton().click();
});

When('I select guest list name {string}', (name: string) => {
   guestCompany.elemets.guestListLabel().contains(name).find('[data-cy="transfer-input"]').click();
});

When('I click and select {string} on guest list dropdown', (name: string) => {
   guestCompany.elemets.transferGuestModal().find('[data-cy="guest-list-dropdown"]').select(name, { force: true });
});

When('I type {string} on firstName input', (guestName: string) => {
   guestCompany.elemets.transferGuestModal().find('[data-cy="firstname-guest-field-search"]').type(guestName, { force: true });
});

When('I click on Transfer button', () => {
   guestCompany.elemets.transferButton().click();
});

Then('I should see the guest list name {string} have number of guest value is {string}', (name: string, number: string) => {
   guestCompany.elemets.guestListName().contains(name).parents('.guest-list').find('span.badge-primary').should('contain', number);
});

When('I click on Guests item on left sidebar', () => {
   guestCompany.elemets.guestItem().click();
});

Then('I should see the guest list with name {string} is visible', (name: string) => {
   guestCompany.elemets.guestListName().contains(name).should('be.visible');
});

Then('The guest list with name {string} can not delete', (name: string) => {
   guestCompany.elemets.guestListName().contains(name).parents('.guest-list').find('[data-cy="guest-list-delete-button"]').should('not.exist');
});

When('I check on select guest input where guest name {string}', (name: string) => {
   guestCompany.elemets.transferGuestModal().find('[data-cy="firstName-block"]').contains(name).parent().find('input[type="checkbox"]').check();
});

Then('I should see the Guest name {string} and {string} belong to guest list name {string}', (name1: string, name2: string, listName: string) => {
   guestCompany.validateSucessTransferList(name1, name2, listName);
});

Then('The guest list with name {string} can not removed', (name: string) => {
   guestCompany.elemets.guestListName().contains(name).should('be.visible');
});

Then('I should see no list is selected', () => {
   guestCompany.elemets.guestNameInput().should('not.be.checked');
});

Then('{string} the warning message is displayed', (message: string) => {
   guestCompany.elemets.warningAlert().contains(message).should('be.visible');
});

Then('The list is sorted by alphabetical order by name', () => {
   guestCompany.validateGuestTableSorted();
});

When('I click on conflick back button', () => {
   guestCompany.elemets.conflictBackButton().click();
});

Then('I should see the Duplicate email visibile on email collumn', () => {
   guestCompany.validateDuplicateEmailVisible();
});

Then('I should see the Duplicate email visibile on email collumn on the Company guest list', () => {
   guestCompany.validateDuplicateCompanyEmailVisible();
});

Then('The Duplicate email not exist on email collumn', () => {
   guestCompany.validateNotExistDuplicateEmail();
});

Then('The Duplicate email not exist on email collumn on the Company guest list', () => {
   guestCompany.validateNotExistDuplicateCompanyEmail();
});

When('I click on Duplicate warning icon', () => {
   guestCompany.elemets.duplicateWarningIcon().click();
});

When('I click on Process duplicates Button on Warning modal', () => {
   guestCompany.elemets.duplicateButton().last().click();
});

When('I click on Retain button where email {string}', (email: string) => {
   guestCompany.elemets.conflictBlock().contains(email).parents('.conflict-bloc').find('[data-cy="retain-button"]').first().click();
});

When('I click conflict confirm button', () => {
   guestCompany.elemets.conflictConfirmButton().click();
});

Then('I should see All guests are removed', () => {
   guestCompanions.element.guestRow().should('have.length', 0);
});

Then('I should see the guests belong to {string} and {string} guest list are visible', (guestList: string, tranferList: string) => {
   cy.get(`td[data-test="guest-guest_list"]:contains(${guestList})`).scrollIntoView().should('be.visible');
   cy.get(`td[data-test="guest-guest_list"]:contains(${tranferList})`).should('be.visible');
});

Then('I should see no guests belong to  {string} and {string} guest list not exist', (guestList: string, tranferList: string) => {
   cy.get(`td[data-test="guest-guest_list"]:contains(${guestList})`).should('have.length', 0);
   cy.get(`td[data-test="guest-guest_list"]:contains(${tranferList})`).should('have.length', 0);
});
