import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import { StringToCypressElementObject } from 'src/support/interface';

class GuestCompanions {
  element = {
    guestCompanionsButton: () => cy.get('[data-cy="guest-companions-item"]'),
    addGuestButton: () => cy.get('[data-cy="add-guest-button"]'),
    firstNameInput: () => cy.get('[data-cy="first-name-input"]'),
    lastNameInput: () => cy.get('[data-cy="last-name-input"]'),
    companyInput: () => cy.get('[data-cy="company-input"]'),
    emailAddressInput: () => cy.get('[data-cy="email-input"]'),
    languageDropdown: () => cy.get('[data-cy="language-dropdown"]'),
    invitedCheckbox: () => cy.get('[data-cy="invited-checkbox"]').find('input'),
    checkInCheckbox: () => cy.get('[data-cy="check-in-checkbox"]').find('input'),
    saveGuestButton: () => cy.get('[data-cy="save-guest-button"]'),
    importGuestButton: () => cy.get('[data-cy="import-guest-file"]'),
    firstNameField: () => cy.get('[data-cy="firstname-field"]'),
    lastNameField: () => cy.get('[data-cy="lastname-field"]'),
    emailAddressField: () => cy.get('[data-cy="email-field"]'),
    companyField: () => cy.get('[data-cy="company-field"]'),
    managerField: () => cy.get('[data-cy="manager-field"]'),
    languageField: () => cy.get('[data-cy="language-field"]'),
    advisorField: () => cy.get('[data-cy="advisor-field"]'),
    mainGuestField: () => cy.get('[data-cy="main_guest-field"]'),
    guestCategoryField: () => cy.get('[data-cy="guest_category-field"]'),
    confirmImportationButton: () => cy.get('[data-cy="confirm-importation-button"]'),
    downloadGuestList: () => cy.get('[data-cy="export-view-button"]'),
    deleteAllGuestButton: () => cy.get('[data-cy="delete-all-guest-button"]'),
    guestRow: () => cy.get('[data-cy="guest-row"]'),
    companionRow: () => cy.get('[data-cy="companion-row"]'),
    importExcelFileButton: () => cy.get('[data-cy="import-excel-file-button"]'),
    uploadExcelFileInput: () => cy.get('[data-cy="upload-xls-input"]'),
    firstNameSortButton: () => cy.get('[data-cy="Firstname"]'),
    lastNameSortButton: () => cy.get('[data-cy="Lastname"]'),
    guestInformationTab: () => cy.get('[data-cy="information-tab"]'),
    guestEventTab: () => cy.get('[data-cy="events-tab"]'),
    guestEmailTab: () => cy.get('[data-cy="emails-tab"]'),
    guestCompanyFirstmameInput: () => cy.get('[data-cy="company-guest-firstname-input"]'),
    guestCompanyLastnameInput: () => cy.get('[data-cy="company-guest-lastname-input"]'),
    guestCompanyCompanyInput: () => cy.get('[data-cy="company-guest-company-input"]'),
    guestCompanyEmailInput: () => cy.get('[data-cy="company-guest-email-input"]'),
    guestCompanyLanguageDropdown: () => cy.get('[data-cy="company-guest-language-dropdown"]'),
    emailNameInput: () => cy.get('[data-cy="name-input"]'),
    emailTimeField: () => cy.get('[data-cy="send-date-field"]'),
    emailStatusDropdown: () => cy.get('[data-cy="status-dropdown"]'),
    guestCompanyButton: () => cy.get('[data-cy="guest-button"]'),
    guestCompanyEventTab: () => cy.get('[data-cy="company-guest-events-tab"]'),
    guestCompanyTable: () => cy.get('[data-cy="guest-company-table"]'),
    eventNameInput: () => cy.get('[data-cy="event-name-input"]'),
    eventDateBlock: () => cy.get('[data-cy="event-date-block"]'),
    eventTypeBlock: () => cy.get('[data-cy="event-type-block"]'),
    eventCategoriesBlock: () => cy.get('[data-cy="event-categories-block"]'),
    eventSubscribedBlock: () => cy.get('[data-cy="event-subscibe-block"]'),
    eventCheckInBlock: () => cy.get('[data-cy="event-checkin-block"]'),
    eventDeclinedBlock: () => cy.get('[data-cy="event-declined-block"]'),
    eventunSubscribedBlock: () => cy.get('[data-cy="event-unsubscibe-block"]'),
    anonymiseButton: () => cy.get('[data-cy="anonymise-button"]'),
    confirmAnonymiseButton: () => cy.get('[data-cy="anonymise-confirm-button"]'),
    manualInvoiceButton: () => cy.get('[data-cy="manual-invoice-item"]'),
    paidCheckbox: () => cy.get('[data-cy="paid-checkbox"]'),
    totalPaidColumn: () => cy.get('[data-cy="total-paid-column"]'),
    delegateFirstNameBlock: () => cy.get('td.guest_delegating-2'),
    managerDropdown: () => cy.get('[data-cy="manager-dropdown"]'),
    managerEmailBlock: () => cy.get('[data-cy="manager-email-block"]'),
    managerSaveButton: () => cy.get('[data-cy="select-manager-save-button"]'),
    guestEmailBlock: () => cy.get('[data-cy="guest-standard-field-email"]'),
    waitingListCheckbox: () => cy.get('[data-cy="waiting-list-checkbox"]'),
    restartValidationButton: () => cy.get('button[type="submit"]'),
  };

  validateGuestCompanyEventTab() {
    this.element.eventNameInput().should('be.visible');
    this.element.eventDateBlock().should('be.visible');
    this.element.eventTypeBlock().should('be.visible');
    this.element.eventCategoriesBlock().should('be.visible');
    this.element.eventSubscribedBlock().should('be.visible');
    this.element.eventCheckInBlock().should('be.visible');
    this.element.eventDeclinedBlock().should('be.visible');
    this.element.eventunSubscribedBlock().should('be.visible');
  }

  validateEmailLanguageDropdown(dataTable: DataTable) {
    dataTable.hashes().forEach((items) => {
      for (var dataName in items) {
        cy.get('[data-cy="status-dropdown"]').find('option').contains(items[dataName]).should('exist');
      }
    });
  }

  validateEmailTabDetail() {
    this.element.emailNameInput().should('be.visible');
    this.element.emailTimeField().should('exist');
  }

  validateGuestCompanyLanguageDropdown(dataTable: DataTable) {
    dataTable.hashes().forEach((items) => {
      for (var dataName in items) {
        guestCompanions.element.guestCompanyLanguageDropdown().find('option').contains(items[dataName]).should('exist');
      }
    });
  }

  validateDisplayedGuestCompanyInformationTab() {
    this.element.guestCompanyFirstmameInput().should('be.visible');
    this.element.guestCompanyLastnameInput().should('be.visible');
    this.element.guestCompanyCompanyInput().should('be.visible');
    this.element.guestCompanyEmailInput().should('be.visible');
  }

  inputGuestCompanyInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.guestCompanyFirstmameInput().clear().type(item.firstName);
      this.element.guestCompanyLastnameInput().clear().type(item.lastName);
      this.element.guestCompanyCompanyInput().clear().type(item.Company);
    });
  }

  validateDisplayGuestLanguageDropdown(dataTable: DataTable) {
    dataTable.hashes().forEach((items) => {
      for (var dataName in items) {
        guestCompanions.element.languageDropdown().find('option').contains(items[dataName]).should('exist');
      }
    });
  }

  validateDisplayedInformationTabCheckbox() {
    this.element.invitedCheckbox().should('be.visible');
    this.element.checkInCheckbox().should('be.visible');
  }

  validateDisplayedGuestTab() {
    this.element.guestInformationTab().should('be.visible');
    this.element.guestEmailTab().should('be.visible');
    this.element.guestEventTab().should('be.visible');
  }

  validateDisplayGuestInformationTabDetail() {
    this.element.firstNameInput().should('be.visible');
    this.element.lastNameInput().should('be.visible');
    this.element.companyInput().should('be.visible');
    this.element.emailAddressInput().should('be.visible');
    this.element.languageDropdown().should('be.visible');
  }

  uploadExcelFile(filePath: string) {
    this.element.importExcelFileButton().click();
    this.element.uploadExcelFileInput().selectFile(filePath, { force: true });
  }

  validateDisplayCreatedGuest(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.guestRow().find('td[data-cy="guest-standard-field-firstname"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-cy="guest-standard-field-firstname"]').contains(item.firstName).should('exist');
      this.element.guestRow().find('td[data-cy="guest-standard-field-lastname"]').contains(item.lastName).should('exist');
      this.element.guestRow().find('td[data-cy="guest-standard-field-company"]').contains(item.company).should('exist');
      this.element.guestRow().find('td[data-cy="guest-standard-field-email"]').contains(item.emailAddress).should('exist');
      this.element.guestRow().find('td[data-cy="guest-standard-field-language"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-cy="guest-standard-field-language"]').contains(item.language).should('exist');
    });
  }

  validateImportCompanyGuest(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.guestRow().find('td[data-test="guest-guest_list"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-test="guest-guest_list"]').contains(item.guestList).should('be.visible');
      this.element.guestRow().find('[data-cy="guest-standard-field-firstname"]').first().scrollIntoView();
      this.element.guestRow().find('[data-cy="guest-standard-field-firstname"]').contains(item.firstName).should('be.visible');
      this.element.guestRow().find('[data-cy="guest-standard-field-lastname"]').contains(item.lastName).should('be.visible');
      this.element.guestRow().find('td[data-test="guest-standard-field-company"]').contains(item.company).should('be.visible');
      this.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(item.emailAddress).should('be.visible');
      this.element.guestRow().find('td[data-test="guest-standard-field-language"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-test="guest-standard-field-language"]').contains(item.language).should('be.visible');
    });
  }

  validateDisplayCreatedCompanion(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.companionRow().find('td[data-cy="guest-standard-field-firstname"]').first().scrollIntoView();
      this.element.companionRow().find('td[data-cy="guest-standard-field-firstname"]').contains(item.firstName).should('be.visible');
      this.element.companionRow().find('td[data-cy="guest-standard-field-lastname"]').contains(item.lastName).should('be.visible');
      this.element.companionRow().find('td[data-cy="guest-standard-field-company"]').contains(item.company).should('be.visible');
      this.element.companionRow().find('td[data-cy="guest-standard-field-email"]').contains(item.emailAddress).should('be.visible');
      this.element.companionRow().find('td[data-cy="guest-standard-field-language"]').first().scrollIntoView();
      this.element.companionRow().find('td[data-cy="guest-standard-field-language"]').contains(item.language).should('be.visible');
      this.element.companionRow().find('.label-companion').first().scrollIntoView();
      this.element.companionRow().find('.label-companion').contains(item.type).should('be.visible');
    });
  }

  validateDipslayCreateGuestWithCategory(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.guestRow().find('td[data-cy="guest-standard-field-firstname"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-cy="guest-standard-field-firstname"]').contains(item.firstName).should('be.visible');
      this.element.guestRow().find('td[data-test="guest-guest_category"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-test="guest-guest_category"]').contains(item.guestCategory).should('be.visible');
      this.element.guestRow().find('td[data-cy="guest-standard-field-lastname"]').contains(item.lastName).should('be.visible');
      this.element.guestRow().find('td[data-cy="guest-standard-field-company"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-cy="guest-standard-field-company"]').contains(item.company).should('be.visible');
      this.element.guestRow().find('td[data-cy="guest-standard-field-email"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-cy="guest-standard-field-email"]').contains(item.emailAddress).should('be.visible');
      this.element.guestRow().find('td[data-cy="guest-standard-field-language"]').first().scrollIntoView();
      this.element.guestRow().find('td[data-cy="guest-standard-field-language"]').contains(item.language).should('be.visible');
    });
  }

  validateDisplayMainGuest(companionName: string, dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.companionRow().find('td[data-cy="guest-standard-field-firstname"]').first().scrollIntoView();
      this.element
        .companionRow()
        .find('td[data-cy="guest-standard-field-firstname"]')
        .contains(companionName)
        .parents('tr')
        .find('[data-cy="main-guest-firstname-block"]')
        .contains(item.firstName)
        .should('exist');
      this.element
        .companionRow()
        .find('td[data-cy="guest-standard-field-firstname"]')
        .contains(companionName)
        .parents('tr')
        .find('[data-cy="main-guest-lastname-block"]')
        .contains(item.lastName)
        .should('exist');
      this.element
        .companionRow()
        .find('td[data-cy="guest-standard-field-firstname"]')
        .contains(companionName)
        .parents('tr')
        .find('[data-cy="main-guest-email-block"]')
        .contains(item.emailAddress)
        .should('exist');
      this.element
        .companionRow()
        .find('td[data-cy="guest-standard-field-firstname"]')
        .contains(companionName)
        .parents('tr')
        .find('[data-cy="main-guest-company-block"]')
        .contains(item.company)
        .should('exist');
    });
  }

  inputGuestInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.firstNameInput().clear().type(item.firstName);
      this.element.lastNameInput().clear().type(item.lastName);
      this.element.companyInput().clear().type(item.company);
      this.element.emailAddressInput().clear().type(item.emailAddress);
    });
  }

  chooseLanguageOption(language: string) {
    switch (language) {
      case 'en':
        this.element.languageDropdown().select(2, { force: true });
        break;
      case 'de':
        this.element.languageDropdown().select(3, { force: true });
        break;
      default:
        this.element.languageDropdown().select(1, { force: true });
    }
  }

  invokeReload(callBack) {
    cy.window().then((win) => {
      win.document.addEventListener('click', () => {
        setTimeout(() => {
          win.document.location.reload();
        }, 5000);
      });
      callBack();
    });
  }

  downloadExportGuestFile() {
    this.invokeReload(() => {
      this.element.downloadGuestList().realClick();
    });
  }

  validateGuestTableSorting(column: string, order: string): void {
    const targetColumn: StringToCypressElementObject = {
      Firstname: cy.get('td[data-test="guest-standard-field-firstname"]'),
      Lastname: cy.get('td[data-test="guest-standard-field-lastname"]'),
    };
    const checkList: string[] = [];
    targetColumn[column]
      .each(($elements) => checkList.push($elements.toArray()[0].innerText))
      .then(() => {
        if (order === 'ascending') {
          expect(checkList).to.ordered.members(checkList.sort());
        } else if (order === 'descending') {
          expect(checkList).to.ordered.members(checkList.sort().reverse());
        }
      });
  }

  validateDisabledGuestCompanionSubscribeCheckbox(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element
        .guestRow()
        .find('[data-cy="guest-standard-field-email"]')
        .contains(item.guestEmail)
        .parents('tr')
        .find('[data-cy="subscribed-checkbox"]')
        .should('be.disabled');
      this.element
        .companionRow()
        .find('[data-cy="guest-standard-field-email"]')
        .contains(item.companionEmail)
        .parents('tr')
        .find('[data-cy="subscribed-checkbox"]')
        .should('be.disabled');
    });
  }
  validateDisabledGuestSubscribeCheckbox(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      guestCompanions.element
        .guestRow()
        .find('[data-cy="guest-standard-field-email"]')
        .contains(item.guestEmail)
        .parents('tr')
        .find('[data-cy="subscribed-checkbox"]')
        .should('be.disabled');
    });
  }
}

export const guestCompanions = new GuestCompanions();
