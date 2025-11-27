import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
class AdminPage {
  elements = {
    adminCheckbox: () => cy.get('#isAdmin'),
    adminItem: () => cy.get('[data-cy="admin-item"]'),
    adminList: () => cy.get('[data-cy="admin-row"]'),
    companyUsersRow: () => cy.get('.company-users-table'),
    addAdminUserButton: () => cy.get('[data-cy="add-admin-user-button"]'),
    nameInput: () => cy.get('input[name="name"]'),
    emailAddressInput: () => cy.get('input[name="email"]'),
    passwordInput: () => cy.get('input[name="password"]'),
    passwordConfirmationInput: () => cy.get('input[name="password_confirmation"]'),
    userCreateEditButton: () => cy.get('[data-cy="user-create-edit-button"]').find('button'),
    roleDropdown: () => cy.get('select[name="role"]'),
    languageDropdown: () => cy.get('select[name="language"]'),
    passwordManagementButton: () => cy.get('[data-cy="password-management-button"]'),
    resetPasswordForm: () => cy.get('.panel-default'),
    faqButton: () => cy.get('[data-cy="FAQ-button"]'),
    noteSection: () => cy.get('.alert-success'),
    userSection: () => cy.get('.page-content'),
    resetPasswordSaveButton: () => cy.get('[data-cy="save-button"]'),
    configurationButton: () => cy.get('[data-cy="configuration-button"]'),
    categoriesButton: () => cy.get('[data-cy="categories-item"]'),
    createCatogoriesButton: () => cy.get('[data-cy="create-categories-button"]'),
    createUpdateButton: () => cy.get('[data-cy="create-new-category-button"]'),
    uploadFileButton: () => cy.get('[data-cy="upload-file-button"]'),
    uploadFileInput: () => cy.get('input[type="file"]'),
    confirmUploadButton: () => cy.get('[data-cy="confirm-upload-button"]'),
    languageButton: () => cy.get('[data-cy="language-button"]'),
    languageOption: () => cy.get('[data-cy="language-option"]'),
    oauth2ConfigurationItem: () => cy.get('[data-cy="oauth2-configuration-item"]'),
    addClientButton: () => cy.get('[data-cy="add-client-button"]'),
    clientNameInput: () => cy.get('[data-cy="client-name-input"]'),
    redirectUrlInput: () => cy.get('[data-cy="redirect-url-input"]'),
    clientCreatButton: () => cy.get('[data-cy="create-client-button"]'),
    clientTable: () => cy.get('[data-cy="client-table"]'),
    usersRow: () => cy.get('[data-cy="imported-users-row"]'),
    smtpConfigurationItem: () => cy.get('[data-cy="configuration-item"]'),
    twoFAConfigurationItem: () => cy.get('[data-cy="2fa-configuration-item"]'),
    ms365Input: () => cy.get('[data-cy="ms365-input"]'),
    emailInput: () => cy.get('[data-cy="emailAddressInput"]'),
    tenantInput: () => cy.get('[data-cy="tenantIdInput"]'),
    clientInput: () => cy.get('[data-cy="clientIdInput"]'),
    clientSecretInput: () => cy.get('[data-cy="clientSecretInput"]').find('input'),
    updateButton: () => cy.get('[data-cy="update-button"]'),
    smtpInput: () => cy.get('[data-cy="smtp-input"]'),
    fromNameInput: () => cy.get('[data-cy="from-name-input"]'),
    smtpHostInput: () => cy.get('[data-cy="smtp-host-input"]'),
    smtpPortInput: () => cy.get('[data-cy="smtp-port-input"]'),
    smtpUsernameInput: () => cy.get('[data-cy="smtp-username-input"]'),
    smtpPasswordInput: () => cy.get('[data-cy="smtp-password-input"]').find('input'),
    stripeConfigurationItem: () => cy.get('[data-cy="stripe-configuration-item"]'),
    publishableKeyInput: () => cy.get('[data-cy="publishable-key-input"]'),
    secretKeyInput: () => cy.get('[data-cy="secret-key-input"]').find('input'),
    twoFactorAuthentication: () => cy.get('[data-cy="two-fa-authentication-block"]'),
  };
  inputSmtpInput(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.fromNameInput().clear().type(item.fromName);
      this.elements.emailInput().clear().type(item.fromEmail);
      this.elements.smtpHostInput().clear().type(item.smtpHost);
      this.elements.smtpPortInput().clear().type(item.port);
      this.elements.smtpUsernameInput().clear().type(item.username);
      this.elements.smtpPasswordInput().clear().type(item.password);
    });
  }

  selectSystemLanguage(language: string) {
    this.elements.languageButton().click().contains(language).click();
  }

  validateDisplayLanguage(language: string) {
    this.elements.languageButton().should('contain', language);
  }

  validateSuccessUpload(note: string, dataTable: DataTable) {
    this.elements.noteSection().contains(note).should('be.visible');
    dataTable.hashes().forEach((item) => {
      this.elements.companyUsersRow().contains(item.emailAddress).should('be.visible');
      this.elements.companyUsersRow().contains(item.emailAddress).scrollIntoView().parent().contains(item.name).should('be.visible');
      this.elements.companyUsersRow().contains(item.emailAddress).scrollIntoView().parent().contains(item.administrator).should('be.visible');
      this.elements.companyUsersRow().contains(item.emailAddress).scrollIntoView().parent().contains(item.language).should('be.visible');
    });
  }

  validateImportList(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.usersRow().contains(item.emailAddress).parent().contains(item.name).scrollIntoView().should('be.visible');
      this.elements.usersRow().contains(item.emailAddress).parent().contains(item.language).scrollIntoView().should('be.visible');
      this.elements.usersRow().contains(item.emailAddress).parent().contains(item.Admin).scrollIntoView().should('be.visible');
      this.elements
        .usersRow()
        .contains(item.emailAddress)
        .scrollIntoView()
        .parent()
        .within(() => {
          if (item.ExternalID.trim()) {
            cy.contains(item.ExternalID).should('be.visible');
          } else {
            cy.get('td')
              .eq(5)
              .invoke('text')
              .then((text) => {
                expect(text.trim()).to.eq('');
              });
          }
        });
    });
  }

  validateEditCategories(categoryName: string, changedName: string) {
    this.elements.userSection().contains(categoryName).should('not.exist');
    this.elements.userSection().contains(changedName).should('be.visible');
  }

  inputCategoryInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.userSection().find('input[name="name"]').clear().type(item.name);
      this.elements.userSection().find('textarea[name="description"]').clear().type(item.description);
    });
  }

  accessCompany() {
    cy.url().should('include', '/event');
  }

  validateDisplayedCreatedNewUser(note: string, name: string, email: string) {
    this.elements.noteSection().contains(note).should('be.visible');
    this.elements.userSection().contains(name).should('be.visible');
    this.elements.userSection().contains(email).should('be.visible');
  }

  inputResetPassword(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.resetPasswordForm().find('input[name="current_email"]').clear().type(item.emailAddress);
      this.elements.resetPasswordForm().find('[data-cy="new-password-input"]').type(item.password);
      this.elements.resetPasswordForm().find('[data-cy="repeat-password-input"]').type(item.repeatPassword);
      this.elements.resetPasswordForm().find('[data-cy="current-password-input"]').type(item.currentPassword);
    });
  }

  inputUserInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.nameInput().clear().type(item.name);
      this.elements.emailAddressInput().clear().type(item.emailAddress);
      this.elements.passwordInput().clear().type(item.password);
      this.elements.passwordConfirmationInput().clear().type(item.passwordConfirmation);
    });
  }

  validateDisplayedAdminList(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.adminList().contains(item.name).should('be.visible');
      this.elements.adminList().contains(item.emailAddress).should('be.visible');
    });
  }

  inputAdminUserInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.nameInput().clear().type(item.name);
      this.elements.emailAddressInput().clear().type(item.emailAddress);
    });
  }

  validateSuccessEditAdminUser(adminName: string, changedName: string) {
    this.elements.adminList().contains(adminName).should('not.exist');
    this.elements.adminList().contains(changedName).should('be.visible');
  }
}

export const adminPage = new AdminPage();
