import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from 'src/pages/advaned-mini-wedsite/guest-companion.page';

When('I click on Guest and Companions item on left sidebar menu', () => {
  guestCompanions.element.guestCompanionsButton().should('be.visible').should('not.be.disabled').realClick();
});

When('I click Add New Guest Button', () => {
  guestCompanions.element.addGuestButton().click();
});

When('I input Guest information with below field', (dataTable: DataTable) => {
  guestCompanions.inputGuestInformation(dataTable);
});

When('I choose {string} option on language dropdown', (language: string) => {
  guestCompanions.chooseLanguageOption(language);
});

When('I select "Yes" on invite field', () => {
  guestCompanions.element.invitedCheckbox().click();
});

When('I select "Yes" on check-in field', () => {
  guestCompanions.element.checkInCheckbox().click();
});

When('I click on Save Guest button', () => {
  guestCompanions.element.saveGuestButton().click();
});

Then('I should see a new guest is created on guest Table with following informartion', (dataTable: DataTable) => {
  guestCompanions.validateDisplayCreatedGuest(dataTable);
});

Then('I should see an imported guest list is created with below informartion', (dataTable: DataTable) => {
  guestCompanions.validateImportCompanyGuest(dataTable);
});

Then('I should see the delegate guest email {string} displayed in Guest delegating section in Guest and Companions table', (delegateGuest: string) => {
  guestCompanions.element.delegateFirstNameBlock().contains(delegateGuest).should('exist');
});

Then('A new companion is create on guest Table with following information', (dataTable: DataTable) => {
  guestCompanions.validateDisplayCreatedCompanion(dataTable);
});

Then('I should see guest with category is imported on guest Table with following information', (dataTable: DataTable) => {
  guestCompanions.validateDipslayCreateGuestWithCategory(dataTable);
});

Then('The Companion name {string} have main guest with below information', (companionName: string, dataTable: DataTable) => {
  guestCompanions.validateDisplayMainGuest(companionName, dataTable);
});

When('I click on import button', () => {
  guestCompanions.element.importGuestButton().click();
});

When('I upload file {string}', (filePath: string) => {
  guestCompanions.uploadExcelFile(filePath);
});

When('I drag firstname field to firstname collumn', () => {
  guestCompanions.element.firstNameField().drag('[data-cy="firstname"]');
});

When('I drag lastname field to lastname collumn', () => {
  guestCompanions.element.lastNameField().drag('[data-cy="lastname"]');
});

When('I drag company field to company collumn', () => {
  guestCompanions.element.companyField().drag('[data-cy="company"]');
});

When('I drag email field to E-Mail Address collumn', () => {
  guestCompanions.element.emailAddressField().drag('[data-cy="E-Mail address"]');
});

When('I drag language field to language collumn', () => {
  guestCompanions.element.languageField().drag('[data-cy="Language"]');
});

When('I drag advisor field to advisor collumn', () => {
  guestCompanions.element.advisorField().drag('[data-cy="Advisor Emai"]');
});

When('I drag manager field to manager collumn', () => {
  guestCompanions.element.managerField().drag('[data-cy="manager"]');
});

When('I drag guest-category field to categories collumn', () => {
  guestCompanions.element.guestCategoryField().drag('[data-cy="categories "]');
});

When('I drag main_guest field to main guest collumn', () => {
  guestCompanions.element.mainGuestField().drag('[data-cy="main guest"]');
});

When('I click on Confirm the importation button', () => {
  guestCompanions.element.confirmImportationButton().should('be.visible').click();
});

When('I click on Export View button', () => {
  guestCompanions.downloadExportGuestFile();
});

When('I click on action button and download Entry Ticket where guest email {string}', (email: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('button[type="button"]')
    .scrollIntoView()
    .should('be.visible')
    .should('not.be.disabled')
    .realHover()
    .then(($btn) => {
      cy.wrap($btn).realClick().wait(1000)
    });
  guestCompanions.element
    .guestRow()
    .find('td[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('[data-cy="download-entry-ticket"]')
    .should('exist')
    .should('be.visible')
    .then(($btn) => {
      cy.wrap($btn).click({ force: true });
    })
});

When('I click on Download Entry Ticket item where guest email {string}', (guestName: string) => {
  guestCompanions.element
    .guestRow()
    .find('td[data-cy="guest-standard-field-email"]')
    .contains(guestName)
    .parents('tr')
    .find('[data-cy="download-entry-ticket"]')
    .then(($btn) => {
      cy.wrap($btn).click();
    })
});

When('I click on access subcribe form button on Guest Action menu where guest email {string}', (guestName: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(guestName)
    .parents('tr')
    .find('[data-cy="access-subscribe-form-item"]')
    .invoke('removeAttr', 'target')
    .click({ force: true });
});

When('I click on edit guest button where guest email {string}', (guestEmail: string) => {
  guestCompanions.element.guestRow().find('td[data-cy="guest-standard-field-email"]').contains(guestEmail).parents('tr').find('[data-cy="edit-guest-button"]').click();
});

When('I click on delete button on Guest Action menu where guest email {string}', (guestEmail: string) => {
  guestCompanions.element.guestRow().find('td[data-cy="guest-standard-field-email"]').contains(guestEmail).parents('tr').find('[data-cy="delete-guest-button"]').click();
});

Then('The Guest with email {string} not exist on guest table', (guestEmail: string) => {
  guestCompanions.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(guestEmail).should('not.exist');
});

Then('The Guest with email {string} not exist on company guest table', (guestEmail: string) => {
  guestCompanions.element.guestRow().find('[data-cy="email-block"]').contains(guestEmail).should('not.exist');
});

Then('I should see the guest with email {string} is visible', (guestName: string) => {
  guestCompanions.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(guestName).should('exist');
});

When('I click on the Sort button next to Firstname in Guest table', () => {
  guestCompanions.element.firstNameSortButton().first().click();
});

When('I click on the Sort button next to Lastname in Guest table', () => {
  guestCompanions.element.lastNameSortButton().first().click();
});

Then('The {string} column should be displayed in {string} order in Active people table', (column: string, order: string) => {
  guestCompanions.validateGuestTableSorting(column, order);
});

Then('I should see the firstName of guest email {string} have edit to {string} successfully', (guestName: string, editName: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="email-block"]')
    .contains(guestName)
    .parent()
    .find('[data-cy="firstName-block"]')
    .should('contain', editName);
});

Then('The guest with email address {string} has not yet been verified', (email: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('td.email_valid')
    .find('svg')
    .should('have.class', 'fa-circle-question');
});

When('I click on action button where guest email {string}', (email: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('button[type="button"]')
    .scrollIntoView()
    .should('be.visible')
    .should('not.be.disabled')
    .realHover().then($btn => {
      cy.wrap($btn).click();
    });
  cy.get('ul.dropdown-menu', { timeout: 3000 }).should('be.visible');
});

When('I click on Set Email as valid item where guest with email {string}', (email: string) => {
  guestCompanions.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(email).parents('tr').find('[data-cy="set-valid-button"]').click();
});

Then('Email address {string} has been verified and is valid', (email: string) => {
  cy.wait(2000)
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('div[data-placement="top"]')
    .find('i')
    .should('have.class', 'fa-check-square');
});

When('I click on anonymise button', () => {
  guestCompanions.element.anonymiseButton().click();
});

When('I click on confirm button on anonymisation of guest list modal', () => {
  guestCompanions.element.confirmAnonymiseButton().dblclick();
});

Then('I should see the download Manual invoice Button is visible', () => {
  guestCompanions.element.manualInvoiceButton().should('be.visible');
});

When('I click on download manual invoice button where guest email {string}', (name: string) => {
  guestCompanions.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(name).parents('tr').find('[data-cy="manual-invoice-item"]').click();
});

Then('I should see Paid column and Paid Amount collumn are visible', () => {
  guestCompanions.element.paidCheckbox().should('exist');
  guestCompanions.element.totalPaidColumn().should('exist');
});

When('I click on Manager dropdown', () => {
  guestCompanions.element.managerDropdown().realClick();
});

Then('I should see manager with email {string} is displayed on manage list', (managerEmail: string) => {
  guestCompanions.element.managerEmailBlock().contains(managerEmail).should('be.visible');
});

When('I check on checkbox button where manager email {string} on manager modal', (managerEmail: string) => {
  guestCompanions.element.managerEmailBlock().contains(managerEmail).parent().find('[data-cy="select-manager-checkbox"]').check();
});

When('I click on save button on manager modal', () => {
  guestCompanions.element.managerSaveButton().click();
});

Then('The guest with email {string} has been assigned to manager with email {string}', (guestEmail: string, managerEmail: string) => {
  guestCompanions.element.guestEmailBlock().contains(guestEmail).parent().find('[data-cy="manager-block"]').should('contain', managerEmail);
});

When('I click on Delete all guest button', () => {
  guestCompanions.element.deleteAllGuestButton().click();
});

When('I check on Acitve the waiting list checkbox', () => {
  guestCompanions.element.waitingListCheckbox().check();
});

When('I uncheck on Acitve the waiting list checkbox', () => {
  guestCompanions.element.waitingListCheckbox().uncheck();
});

Then('I should see the waiting list checkbox where guest email {string} is checked and have value {string}', (guestemail: string, number: number) => {
  guestCompanions.element
    .guestEmailBlock()
    .contains(guestemail)
    .parents('tr')
    .find('[data-cy="waiting-list-checkbox"]')
    .should('be.checked')
    .parent()
    .and('contain', number);
});

Then(
  'I should see the waiting list checkbox where guest email {string} and companion email {string} is checked and have value {string}',
  (guestemail: string, companionEmail: string, number: number) => {
    guestCompanions.element
      .guestEmailBlock()
      .contains(guestemail)
      .parents('tr')
      .find('[data-cy="waiting-list-checkbox"]')
      .should('be.checked')
      .parent()
      .and('contain', number);
    guestCompanions.element
      .guestEmailBlock()
      .contains(companionEmail)
      .parents('tr')
      .find('[data-cy="waiting-list-checkbox"]')
      .should('be.checked')
      .parent()
      .and('contain', number);
  }
);

Then('The waitinglist checkbox where guest email {string} is disabled', (guestemail: string) => {
  guestCompanions.element.guestEmailBlock().contains(guestemail).parents('tr').find('[data-cy="waiting-list-checkbox"]').should('be.disabled');
});

Then('The waitinglist checkbox where guest email {string} and companion email {string} is disabled', (guestemail: string, companionEmail: string) => {
  guestCompanions.element.guestEmailBlock().contains(guestemail).parents('tr').find('[data-cy="waiting-list-checkbox"]').should('be.disabled');
  guestCompanions.element.companionRow().contains(companionEmail).parents('tr').find('[data-cy="waiting-list-checkbox"]').should('be.disabled');
});

Then('I should see the waiting list checkbox is disabled', () => {
  guestCompanions.element.waitingListCheckbox().should('be.disabled');
});

When('I uncheck on the waiting list checkbox where guest email {string}', (email: string) => {
  guestCompanions.element.guestEmailBlock().contains(email).parents('tr').find('[data-cy="waiting-list-checkbox"]').uncheck();
});

Then('The subscribe checkbox is disabled where below guest email', (dataTable: DataTable) => {
  guestCompanions.validateDisabledGuestCompanionSubscribeCheckbox(dataTable);
});

Then('The subscribe checkbox is disabled where guest email', (dataTable: DataTable) => {
  guestCompanions.validateDisabledGuestSubscribeCheckbox(dataTable);
});

When('I click on Restart validation button', () => {
  guestCompanions.element.restartValidationButton().first().click();
});

When('I wait wait for the system to update the invalid email to valid', () => {
  cy.wait(6000);
});

Then('The Received email notifications checkbox is checked', () => {
  cy.get('label.centered-checkbox').find('input[type="checkbox"]').should('be.checked');
});

When('I uncheck The Received email notifications checkbox', () => {
  cy.get('label.centered-checkbox').find('input[type="checkbox"]').uncheck();
});

Then('The Received email notifications checkbox is unchecked', () => {
  cy.get('label.centered-checkbox').find('input[type="checkbox"]').should('not.be.checked');
});

When('I click on Download invitation item where guest email {string}', (email: string) => {
  guestCompanions.element.guestRow().find('[data-cy="guest-standard-field-email"]').contains(email).parents('tr').find('[data-cy="invitation-download-button"]').then(($btn) => {
    cy.wrap($btn).click();
  })
});

When('I click on action button and download invitation item where guest email {string}', (email: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('button[type="button"]')
    .scrollIntoView()
    .should('be.visible')
    .should('not.be.disabled')
    .realHover()
    .then(($btn) => {
      cy.wrap($btn).click();
    });
  guestCompanions.element
    .guestRow()
    .find('[data-cy="guest-standard-field-email"]')
    .contains(email)
    .parents('tr')
    .find('[data-cy="invitation-download-button"]')
    .should('exist')
    .should('be.visible')
    .then(($btn) => {
      cy.wrap($btn).click({ force: true });
    });
});

