import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { eventEmail } from 'src/pages/event/email.page';

When('I click on email item on left sidebar menu', () => {
  eventEmail.elements.emailsItem().click();
});

When('I click on Add an invitation Button', () => {
  eventEmail.elements.addInvitationButton().click();
});

Then('I should see default email have name {string}', (email: string) => {
  eventEmail.elements.sendAddressInput().should('contain', email);
  eventEmail.elements.mailEditionContainer().find('iframe#mail-edition-container__bee-plugin-frame').should('be.visible');
});

When('I select {string} on Mail Collumn dropdown', (option: string) => {
  eventEmail.selectNameColumnOption(option);
});

When('I type {string} on object input', (object: string) => {
  eventEmail.loadIframe();
  eventEmail.elements.objectInput().clear().type(object);
});

When('I click on Add an other Button', () => {
  eventEmail.elements.addAnotherButton().click();
});

When('I should see the email Iframe is displayed', () => {
  eventEmail.elements.mailEditionContainer().find('iframe#mail-edition-container__bee-plugin-frame').should('be.visible');
});

When('I click on the Guest Tab button', () => {
  eventEmail.elements.guestTab().click();
});

When('I click on Select All Guest button on Filter row', () => {
  eventEmail.elements.selectAllButton().click();
});

Then('I should see an invitation with name {string} is displayed on Others Email section', (name: string) => {
  eventEmail.elements.emailSection().contains(name).should('exist');
});

Then('I should see an invitation with name {string} is displayed on Invitaiton Email section', (name: string) => {
  eventEmail.elements.emailSection().contains(name).should('exist');
});

When('I click on Save Button', () => {
  cy.wait(1000)
  cy.clickElement('[data-cy="save-button"]')
});

When('I click on the Send button', () => {
  eventEmail.elements.sentButton().click();
});

When('I type password on confirm pasword input', () => {
  // eventEmail.elements.confirmPasswordInput().clear().type(`${Cypress.env('adminPassword')}`, { force: true });
  eventEmail.elements.confirmPasswordInput().clear().type('Abc@1234', { force: true });
});

When('I type superadmin password on confirm pasword input', () => {
  eventEmail.elements.confirmPasswordInput().type(`${Cypress.env('superAdminPassword')}{enter}`);
});

When('I click on Send button on confirm modal', () => {
  eventEmail.elements.confirmSentButton().click();
});

When('I click on the Jobs Tab Button', () => {
  eventEmail.elements.jobTab().click();
});

When('I click on Add Schedule Job button', () => {
  eventEmail.elements.schedulejobAddButton().click();
});

When('I input {string} day later on Date input on Scheduled the e-mail sending modal', (date: number) => {
  eventEmail.inputScheduleDate(date);
});

When('I check on All Guest Checkbox', () => {
  eventEmail.elements.allGuestInput().click();
});

When('I type password on Password input', () => {
  eventEmail.elements.scheduledPasswordInput().click().realType(`${Cypress.env('adminPassword')}`);
});

When('I click on Validate Button', () => {
  eventEmail.elements.validateButton().click();
});

Then('I should see a schedule job is create on Scheduled jobs section with below information', (dataTable: DataTable) => {
  eventEmail.validateCreatedScheduleJob(dataTable);
});

When('I click on edit button where Schedule name {string}', (jobName: string) => {
  eventEmail.elements.emailSection().contains(jobName).parent().find('[data-cy="schedule-job-edit-button"]').click();
});

When('I click on edit job button', () => {
  eventEmail.elements.editJobButton().click().wait(1000);
});

When('I click on the Cancel job button', () => {
  eventEmail.elements.cancelJobButton().click();
});

When('I click on Update job button on Schedlue email modal', () => {
  eventEmail.elements.updateJobButton().click({ force: true });
});

When('I check on Filter Guest Checkbox', () => {
  eventEmail.elements.filterGuestInput().click();
});

When('I select {string} on Type dropdown', (option: string) => {
  eventEmail.selectTypeDropdownOption(option);
});

When('I select {string} on Invited dropdown', (option: string) => {
  eventEmail.selectInvitedDropdownOption(option);
});

When('I select {string} on Check-in dropdown', (option) => {
  eventEmail.selectCheckInDropdownOption(option);
});

When('I click on the Add a declination message button', () => {
  eventEmail.elements.addDeclineMessageButton().click();
});

When('I input {string} on content FR input', (content: string) => {
  eventEmail.elements.frContentInput().type(content);
});

When('I input {string} on content EN input', (content: string) => {
  eventEmail.elements.enContentInput().type(content);
});

When('I input {string} on content DE input', (content: string) => {
  eventEmail.elements.deContentInput().type(content);
});

When('I click on the save button on declination message configuration page', () => {
  eventEmail.elements.declinationMessageSaveButton().click();
});

When('I click on Feature flags item on left sidebar', () => {
  eventEmail.elements.featureFlagItem().click();
});

When('I click on Edit button where feature name {string}', (name: string) => {
  eventEmail.elements.featureTable().contains(name).parent().find('[data-cy="edit-button"]').click();
});

When('I check on status checkbox', () => {
  eventEmail.elements.statusCheckbox().click();
});

When('I uncheck on status checkbox', () => {
  eventEmail.elements.statusCheckbox().click();
});

When('I click on Update button on Edit Flag field', () => {
  eventEmail.elements.flagUpdateButton().click();
});

Then('I should see the feature name {string} have status {string}', (name: string, value: string) => {
  eventEmail.elements.featureTable().contains(name).parent().should('contain', value);
});

Then('I should see the serve label of jobs name {string} have value {string}', (jobId: string, value: string) => {
  eventEmail.elements.jobNameBlock().contains(jobId).parents('.panel-job').should('contain', value);
});

When('I click on export to XLS button', () => {
  eventEmail.elements.exportXlsButton().should('be.visible').click();
});

When('I click on Send Now button', () => {
  eventEmail.elements.sendNowButton().click();
});

When('I click on Edit Fr Button on Decline of registration field', () => {
  eventEmail.elements.declineRegistrationField().parent().find('[data-cy="confirm-email-fr-button"]').click();
});

When('I click on Edit En Button on Decline of registration field', () => {
  eventEmail.elements.declineRegistrationField().parent().find('[data-cy="confirm-email-en-button"]').click();
});

When('I click on Edit De Button on Decline of registration field', () => {
  eventEmail.elements.declineRegistrationField().parent().find('[data-cy="confirm-email-de-button"]').click();
});

When('I add link to subscription on minisite', () => {
  eventEmail.addSubscriptionLjnk();
});

When('I Add participation confirmation link', () => {
  eventEmail.addParticipationConfirmationLink();
});

When('I add merge tag for guest {string}', (tagName: string) => {
  eventEmail.addMergeTag();
});

When('I click on Edit en Button on {string} field', (name: string) => {
  eventEmail.elements.systemEmailBlock().contains(name).parent().find('a[data-test="email-confirm-button-edit-en"]').click();
});

When('I add "Manual invoice" link into the content', () => {
  eventEmail.addManualInvoiceLink();
});

When('I add download link for tickets', () => {
  eventEmail.addTicketDownloadLink();
});

When('I add specific text into the content', () => {
  eventEmail.addSpecificText();
});

When('I Add button to decline the invitation', () => {
  eventEmail.addDeclinationInvitationButton();
});

When('I Add button to access to the subscription', () => {
  eventEmail.addAccessSubcriptionButton();
});

When('I add layout with dynamic content', () => {
  eventEmail.addDynamicContent();
});

When('I add an invitation with webex button', () => {
  eventEmail.addWebexInvitationButton();
});

Then('I should see Url input should have value {string}', (value) => {
  eventEmail.elements.iframSection().find('.BeeLink_linkWrapper__Nfygl').find('input.InputText_input__Hyz76').invoke('val').should('equal', value);
});

Then('I should see the success icon is displayed', () => {
  eventEmail.elements.successSendIcon().should('be.visible');
});

Then('I should see the system email with {string} not exist', (fieldName: string) => {
  eventEmail.elements.systemEmailBlock().contains(fieldName).should('not.exist');
});

When('I click on Show Button where invitation name {string}', (jobName: string) => {
  eventEmail.elements.emailSection().contains(jobName).parent().find('a[title="Preview"]').invoke('removeAttr', 'target').click();
});

When('I can add a special link in the emails to access to the download page', () => {
  eventEmail.addDownloadTicketLink();
});

When('I click on render Button', () => {
  eventEmail.elements.renderButton().invoke('removeAttr', 'target').click();
});

When('I click on download Button where main guest email {string}', (email: string) => {
  eventEmail.elements.ticketDownloadPage().contains(email).parent().find('a').invoke('removeAttr', 'target').click();
});

When('I click on download Button where companion email {string}', (email: string) => {
  eventEmail.elements.ticketDownloadPage().contains(email).parent().find('a').invoke('removeAttr', 'target').click();
});

When('I click on download all button on download ticket page', () => {
  eventEmail.elements.downloadAllButton().invoke('removeAttr', 'target').click();
});

When('I click on Email Tab button', () => {
  eventEmail.elements.emailTab().click();
});

When('I click confirm button on Scheduled Modal', () => {
  cy.get('div.modal-footer').find('button.btn-danger').click();
});

When('I add image file {string} to the email', (filePath: string) => {
  eventEmail.addImageToEmail(filePath);
});

When('I drag Image Button to the email content', () => {
  eventEmail.dragImageButton();
});

When('I click on Browser Button', () => {
  eventEmail.clickBrowserButton();
});

When('I select the image file {string}', (file: string) => {
  eventEmail.selectImageFile(file);
});

When('I select {string} on email template dropdown', (templateName: string) => {
  cy.selectItemInDropdown(templateName, '#template-load-select')
  cy.wait(2000)
})

When('I click on Delete template button on the email page', () => {
  cy.clickElement('#btn-delete-template')
})

When('I click on load template button on the email page', () => {
  cy.clickElement('#btn-load-template')
})

Then('I should see The From Name input and From mail address input are displayed', () => {
  eventEmail.elements.fromNameInput().should('be.visible');
  eventEmail.elements.fromMailAddressInput().should('be.visible');
});