import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from '../advaned-mini-wedsite/guest-companion.page';

class GuestCompany {
  elemets = {
    guestButton: () => cy.get('[data-cy="guest-button"]'),
    uploadXlsButton: () => cy.get('[data-cy="upload-xls-input"]'),
    listNameInput: () => cy.get('[data-cy="guest-list-name"]'),
    duplicateWarningIcon: () => cy.get('[data-cy="duplicate-warning-icon"]'),
    downloadXlsButton: () => cy.get('[data-cy="download-xls-format-button"]'),
    selectGuestInDatabaseButton: () => cy.get('[data-cy="import-from-database-button"]'),
    selectAllGuestButton: () => cy.get('[data-cy="select-all-guest-button"]'),
    addButton: () => cy.get('[data-cy="add-button"]'),
    yesButton: () => cy.get('[data-cy="yes-button"]'),
    deleteInListButton: () => cy.get('[data-cy="in-list-delete-button"]'),
    deleteInEventButton: () => cy.get('[data-cy="event-delete-all-button"]'),
    deleteAllInListButton: () => cy.get('[data-cy="in-list-delete-all-button"]'),
    deleteAllInEventButton: () => cy.get('[data-cy="event-delete-all-button"]'),
    updateButton: () => cy.get('[data-cy="update-button"]'),
    guestListItem: () => cy.get('[data-cy="guest-list-item"]'),
    guestItem: () => cy.get('[data-cy="guest-item"]'),
    addListButton: () => cy.get('[data-cy="create-guest-list-button"]'),
    nameInput: () => cy.get('[data-cy="name-input"]'),
    createListButton: () => cy.get('[data-cy="create-new-list-button"]'),
    guestListName: () => cy.get('[data-cy="guest-list-name"]'),
    transferGuestButton: () => cy.get('[data-cy="transfer-guest-button"]'),
    transferButton: () => cy.get('[data-cy="transfer-button"]'),
    guestNameInput: () => cy.get('[data-cy="list-name-input"]'),
    warningAlert: () => cy.get('.alert-danger'),
    firstNameCollumn: () => cy.get('[data-cy="firstName-block"]'),
    transferGuestModal: () => cy.get('#send-modal-body'),
    guestListLabel: () => cy.get('.alert-info'),
    deleteAllButton: () => cy.get('[data-cy="delete-all-button"]'),
    conflictBackButton: () => cy.get('[data-cy="conflict-back-button"]'),
    duplicateButton: () => cy.get('[data-cy="process-duplicate-button"]'),
    conflictConfirmButton: () => cy.get('[data-cy="conflict-confirm-button"]'),
    conflictBlock: () => cy.get('[data-cy="conflict-block"]'),
    guestListCollumn: () => cy.get(`td[data-test="guest-guest_list"]`),
  };

  validateDuplicateCompanyEmailVisible() {
    guestCompanions.element
      .guestRow()
      .find(`[data-cy="email-block"]`)
      .then(($columnValues) => {
        const textValues = $columnValues.map((index, element) => Cypress.$(element).text()).get();
        const hasDuplicateText = textValues.some((text, index) => textValues.indexOf(text) !== index);
        expect(hasDuplicateText).to.be.true;
      });
  }

  validateDuplicateEmailVisible() {
    guestCompanions.element
      .guestRow()
      .find(`[data-cy="guest-standard-field-email"]`)
      .then(($columnValues) => {
        const textValues = $columnValues.map((index, element) => Cypress.$(element).text()).get();
        const hasDuplicateText = textValues.some((text, index) => textValues.indexOf(text) !== index);
        expect(hasDuplicateText).to.be.true;
      });
  }

  validateNotExistDuplicateCompanyEmail() {
    guestCompanions.element
      .guestRow()
      .find(`[data-cy="email-block"]`)
      .then(($columnValues) => {
        const textValues = $columnValues.map((index, element) => Cypress.$(element).text()).get();
        const hasDuplicateText = textValues.some((text, index) => textValues.indexOf(text) !== index);
        expect(hasDuplicateText).to.be.false;
      });
  }
 
  validateNotExistDuplicateEmail() {
    guestCompanions.element
      .guestRow()
      .find(`[data-cy="guest-standard-field-email"]`)
      .then(($columnValues) => {
        const textValues = $columnValues.map((index, element) => Cypress.$(element).text()).get();
        const hasDuplicateText = textValues.some((text, index) => textValues.indexOf(text) !== index);
        expect(hasDuplicateText).to.be.false;
      });
  }

  validateGuestTableSorted() {
    this.elemets
      .firstNameCollumn()
      .invoke('text')
      .then((columnText) => {
        const values = columnText.trim().split(/\s+/);
        const isSorted = values.every((value, index, array) => {
          if (index === 0) return true;
          return value.localeCompare(array[index - 1]) >= 0;
        });
        expect(isSorted).to.be.true;
      });
  }

  validateImportGuest(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      guestCompanions.element.guestRow().find('[data-cy="firstName-block"]').contains(item.firstName).should('be.visible');
      guestCompanions.element.guestRow().find('[data-cy="lastName-block"]').contains(item.lastName).should('be.visible');
      guestCompanions.element.guestRow().find('[data-cy="email-block"]').contains(item.emailAddress).should('be.visible');
      guestCompanions.element.guestRow().find('[data-cy="company-block"]').first().scrollIntoView();
      guestCompanions.element.guestRow().find('[data-cy="company-block"]').contains(item.company).should('be.visible');
      guestCompanions.element.guestRow().find('[data-cy="language-block"]').contains(item.language).should('exist');
      guestCompanions.element.guestRow().find('[data-cy="firstName-block"]').first().scrollIntoView();
    });
  }

  validateSucessTransferList(name1: string, name2: string, listName: string) {
    guestCompanions.element.guestRow().find('[data-cy="firstName-block"]').contains(name1).parent().find('.label-guest').should('contain', listName);
    guestCompanions.element.guestRow().find('[data-cy="firstName-block"]').contains(name2).parent().find('.label-guest').should('contain', listName);
  }
}

export const guestCompany = new GuestCompany();
