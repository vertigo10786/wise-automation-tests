import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import dayjs from 'dayjs';
class EventEmail {
  elements = {
    emailsItem: () => cy.get('[data-cy="emails-item"]'),
    addInvitationButton: () => cy.get('[data-cy="add-invitation-button"]'),
    sendAddressInput: () => cy.get('[data-cy="sending-address-input"]'),
    nameColumnDropdown: () => cy.get('[data-cy="name-column-dropdown"]'),
    sentButton: () => cy.get('[data-cy="sent-button"]'),
    confirmPasswordInput: () => cy.get('[data-cy="confirm-password-input"]'),
    scheduledPasswordInput: () => cy.get('[data-cy="password-input"]'),
    confirmSentButton: () => cy.get('[data-cy="confirm-sent-button"]'),
    objectInput: () => cy.get('[data-cy="object-input"]'),
    emailSaveButton: () => cy.get('[data-cy="save-button"]'),
    guestTab: () => cy.get('[data-cy="Guests-tab"]'),
    jobTab: () => cy.get('[data-cy="Jobs-tab"]'),
    schedulejobAddButton: () => cy.get('[data-cy="add-schedule-job-button"]'),
    allGuestInput: () => cy.get('[data-cy="all-guest-input"]'),
    filterGuestInput: () => cy.get('[data-cy="filter-guest-input"]'),
    validateButton: () => cy.get('[data-cy="validate-button"]'),
    emailSection: () => cy.get('[data-cy="email-section"]'),
    editJobButton: () => cy.get('[data-cy="edit-job-button"]'),
    cancelJobButton: () => cy.get('[data-cy="cancel-job-button"]'),
    updateJobButton: () => cy.get('[data-cy="update-job-button"]'),
    filterTypeDropdown: () => cy.get('[data-cy="filter-type-dropdown"]'),
    invitedDropdown: () => cy.get('#send-modal-body').find('[data-cy="invited"]'),
    checkInDropdown: () => cy.get('#send-modal-body').find('[data-cy="checkin"]'),
    addDeclineMessageButton: () => cy.get('[data-cy="add-decline-message-button"]'),
    frContentInput: () => cy.get('[data-cy="content-fr-input"]'),
    enContentInput: () => cy.get('[data-cy="content-en-input"]'),
    deContentInput: () => cy.get('[data-cy="content-de-input"]'),
    declinationMessageSaveButton: () => cy.get('[data-cy="declination-message-save-button"]'),
    featureFlagItem: () => cy.get('[data-cy="feature-flag-item"]'),
    statusCheckbox: () => cy.get('[data-cy="status-checkbox"]'),
    flagUpdateButton: () => cy.get('[data-cy="update-button"]').find('button'),
    jobNameBlock: () => cy.get('[data-cy="jobs-name-block"]'),
    exportXlsButton: () => cy.get('[data-cy="export-xls-button"]'),
    sendNowButton: () => cy.get('[data-cy="send-now-button"]'),
    mailEditionContainer: () => cy.get('#mail-edition-container'),
    addAnotherButton: () => cy.get('[data-cy="add-another-email"]'),
    selectAllButton: () => cy.get('[data-cy="select-all-button"]'),
    featureTable: () => cy.get('table'),
    declineRegistrationField: () => cy.get('[data-cy="decline-registration-field"]'),
    specialLinkButton: () => cy.iframe().find('button.href-special-link--cs'),
    groupList: () => cy.iframe().find('ul.SelectableItemsList_groupsList__2VauB').find('li'),
    specialLinkList: () => cy.iframe().find('ul.SelectableItemsList_specialLinksList__2VauB').find('li'),
    iframeButton: () => cy.iframe().find('div.SidebarModule_imageDrag__-XEVH').eq(1),
    dropBlock: () => cy.iframe().find('div.drop-target'),
    contentButton: () => cy.iframe().find('button#content'),
    imageButton: () => cy.iframe().find('span[data-qa="sidebar-module-image"]'),
    specificTextButton: () => cy.iframe().find('span[data-qa="sidebar-module-text"]'),
    draggedButton: () => cy.iframe().find('div.buttonmodule__wrapper'),
    mergeTagButton: () => cy.iframe().find('button.tox-tbtn--select'),
    phoneNUmberTag: () => cy.iframe().find('button.tox-button--secondary').eq(5),
    pageBody: () => cy.get('body'),
    systemEmailBlock: () => cy.get('.email-card'),
    dynamicContentButton: () => cy.iframe().find('span[data-qa="sidebar-module-dynamiccontent"]'),
    iframSection: () => cy.iframe(),
    successSendIcon: () => cy.get('[data-cy="success-icon"]'),
    renderButton: () => cy.get('table.button_block').find('a'),
    ticketDownloadPage: () => cy.get('div.download-element'),
    downloadAllButton: () => cy.get('[data-cy="download-all-button"]'),
    emailTab: () => cy.get('[data-cy="Email-tab"]'),
    fromNameInput: () => cy.get('[data-cy="from-name-input"]'),
    fromMailAddressInput: () => cy.get('[data-cy="emailAddressInput"]'),
  };

  addDownloadTicketLink() {
    this.loadIframe();
    this.elements.dropBlock().should('be.visible');
    this.elements.iframeButton().should('be.visible');
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().last().click().wait(1000);
    this.elements.specialLinkList().eq(2).click().wait(1000);
  }

  addSubscriptionLjnk() {
    this.loadIframe();
    this.elements.dropBlock().should('be.visible').wait(1000);
    this.elements.iframeButton().should('be.visible');
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().first().click().wait(1000);
    this.elements.specialLinkList().eq(2).click().wait(1000);
  }

  addParticipationConfirmationLink() {
    this.loadIframe();
    this.elements.dropBlock().should('be.visible').wait(1000);
    this.elements.iframeButton().should('be.visible');
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().last().click().wait(1000);
    cy.iframe().find('ul.SelectableItemsList_specialLinksList__2VauB').find('li').eq(0).click().wait(1000);

  }

  addMergeTag() {
    this.elements.pageBody().click(1000, 1000);
    this.elements.mergeTagButton().click({ force: true }).wait(1000);
    this.elements.phoneNUmberTag().click({ force: true }).wait(1000);
  }

  addManualInvoiceLink() {
    this.loadIframe();
    this.elements.dropBlock().should('be.visible').wait(1000);
    this.elements.iframeButton().should('be.visible');
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().last().click().wait(1000);
    this.elements.specialLinkList().eq(3).click().wait(1000);
  }

  addTicketDownloadLink() {
    this.elements.dropBlock().should('be.visible');
    this.elements.contentButton().click().click();
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().last().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().last().click().wait(1000);
    this.elements.specialLinkList().eq(1).click().wait(1000);
  }

  addSpecificText() {
    this.loadIframe();
    this.elements.specificTextButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
  }

  addDeclinationInvitationButton() {
    this.loadIframe();
    this.elements.dropBlock().should('be.visible').wait(1000);
    this.elements.iframeButton().should('be.visible');
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().first().click().wait(1000);
    this.elements.specialLinkList().eq(3).click().wait(1000);
  }

  addAccessSubcriptionButton() {
    this.elements.dropBlock().should('be.visible').wait(1000);
    this.elements.contentButton().click();
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().last().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().first().click().wait(1000);
    this.elements.specialLinkList().eq(4).click().wait(1000);
  }

  addDynamicContent() {
    this.elements.contentButton().click().click();
    this.loadIframe();
    this.elements.dynamicContentButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(3000); //Wait To Drag //
    this.elements.dynamicContentButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(3000); //Wait To Drag //
  }

  addWebexInvitationButton() {
    this.loadIframe();
    this.elements.dropBlock().should('be.visible').wait(1000);
    this.elements.iframeButton().should('be.visible');
    this.elements.iframeButton().as('target');
    this.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(1000);
    this.elements.draggedButton().last().click().wait(1000);
    this.elements.specialLinkButton().click().wait(1000);
    this.elements.groupList().first().click().wait(1000);
    this.elements.specialLinkList().eq(1).click().wait(1000);
  }

  loadIframe() {
    this.elements.mailEditionContainer().find('iframe#mail-edition-container__bee-plugin-frame').should('be.visible');
    cy.frameLoaded('#mail-edition-container__bee-plugin-frame');
    this.elements.dropBlock().should('be.visible');
  }

  selectTypeDropdownOption(option:string) {
    cy.get('[data-cy="type-dropdown"]').select(4)
    // cy.selectItemInDropdown(option, '[data-cy="type-dropdown"]');
  }

  selectInvitedDropdownOption(option:string) {
    switch (option) {
      case 'yes':
        this.elements.invitedDropdown().select(1);
        break;
      default:
        this.elements.invitedDropdown().select(2);
    }
  }

  selectCheckInDropdownOption(option) {
    switch (option) {
      case 'yes':
        this.elements.checkInDropdown().select(1);
        break;
      default:
        this.elements.checkInDropdown().select(2);
    }
    cy.wait(1000);
  }

  validateCreatedScheduleJob(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      const day = dayjs().add(parseInt(item.planification), 'day').format('DD/MM/YYYY');
      cy.get('[data-cy="job-id-section"]').contains(item.jobName).should('be.visible');
      cy.get('[data-cy="recipient-field"]').contains(item.recipients).should('be.visible');
      cy.get('[data-cy="planification-field"]').contains(day).should('be.visible');
    });
  }

  inputScheduleDate(date: number) {
    const day = dayjs().add(date, 'day').format('DD/MM/YYYY');
    cy.get('[data-cy="date-input"]').find('input').clear().type(day);
    this.elements.pageBody().click(1000, 1000); // Close Date Dropdown //
  }

  selectNameColumnOption(option: string) {
    switch (option) {
      case 'company':
        this.elements.nameColumnDropdown().select(1);
        break;
      case 'language':
        this.elements.nameColumnDropdown().select(2);
        break;
      default:
        this.elements.nameColumnDropdown().select(3);
    }
  }

  dragImageButton() {
    this.elements.contentButton().click().click();
    this.loadIframe();
    this.elements.imageButton().as('target');
    eventEmail.elements.dropBlock().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop')
    );
    cy.wait(3000); //Wait To Drag //
  }

  clickBrowserButton() {
    cy.iframe().find('button.StageModuleImage_button__cOFvM').click();
  }

  addImageToEmail(filePath: string) {
    cy.iframe().find('button.filemanager__button__upload').click();
    cy.iframe().find('input[type="file"]').selectFile(filePath, { force: true });
  }

  selectImageFile(file: string) {
    eventEmail.elements.mailEditionContainer().find('iframe#mail-edition-container__bee-plugin-frame').should('be.visible');
    cy.frameLoaded('#mail-edition-container__bee-plugin-frame');
    cy.iframe().find('li.FileManagerList_listItem__n4-mf').should('be.visible').find('button[data-qa="card-insert-button"]').click();
    cy.wait(3000);
  }
}
export const eventEmail = new EventEmail();
