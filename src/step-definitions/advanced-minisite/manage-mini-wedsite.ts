import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { manageMinisite } from '/Users/admin/pp-testcase/src/pages/advaned-mini-wedsite/manage-minisite.page';
import { eventEmail } from 'src/pages/event/email.page';
import { minisiteStep } from 'src/pages/event/minisite-step';
import { scribeForm } from 'src/pages/event/subcribe-form.page';

When('I click on Open button where event name {string} on event list', (eventName: string) => {
  const event = eventName.replace(/[-[\]{}()*+?.,\\^$|#\s]/g, '\\$&');
  minisiteStep.elements
    .eventListSection()
    .contains(new RegExp('^' + event + '$'))
    .parents('tr')
    .find('[data-cy="event-open-button"]')
    .click();
});

When('I click on Advanced mini-wedsite on left sidebar menu', () => {
  manageMinisite.elements.advancedMiniWedsiteItem().click();
});

When('I click on the button Create a minisite', () => {
  manageMinisite.elements.createMinisiteButton().click();
});

When('I input {string} on Title input', (title: string) => {
  manageMinisite.elements.minisiteTitleInput().eq(0).clear().type(title);
  manageMinisite.elements.minisiteTitleInput().eq(1).clear().type(title);
  manageMinisite.elements.minisiteTitleInput().eq(2).clear().type(title);
  manageMinisite.elements.minisiteTitleInput().eq(3).clear().type(title);
});

When('I input {string} on Access Url input', (url: string) => {
  manageMinisite.elements.minisiteAccessUrlInput().clear().type(url);
});

When('I upload people file {string} by clicking on choose file button', (filePath: string) => {
  manageMinisite.elements.uploadBackgroundFileInput().selectFile(filePath, { force: true });
});

When('I select {string} on font dropdown', (font: string) => {
  manageMinisite.selectTitleFont(font);
});

When('I choose {string} on Menu background color', (color: string) => {
  manageMinisite.chooseBackgroundColor(color);
});

When('I upload Top Page image file {string} by clicking on choose file button', (filePath: string) => {
  manageMinisite.elements.uploadTopImageFileInput().selectFile(filePath, { force: true });
});

When('I select {string} on Top Image allignment dropdown', (allign: string) => {
  manageMinisite.selectTopAllignment(allign);
});

When('I input {string} on Top Image Size', (size: string) => {
  manageMinisite.elements.topImagSizeInput().clear().type(size);
});

When('I click on Create button', () => {
  manageMinisite.elements.createButton().click();
});
When('I click on Update button', () => {
  manageMinisite.elements.createButton().click();
});

Then('I should see a minisite is created with following info', (dataTable: DataTable) => {
  manageMinisite.validateDisplayCreatedMinisite(dataTable);
});

When('I click on Edit properties button', () => {
  manageMinisite.elements.editPropertiesButton().click();
});

When('I click on Template button', () => {
  manageMinisite.elements.templateButton().click();
});

Then('I should see Template section is displayed', () => {
  manageMinisite.elements.templateSection().should('be.visible');
});

When('I click on Save as new Template button on Template section', (name: string) => {
  manageMinisite.elements.templateSaveButton().realClick();
});

When('I click on Save as new Template button and set template name {string}', (name: string) => {
  cy.window().then((p) => {
    cy.stub(p, 'prompt').returns(name);
  });
  manageMinisite.elements.templateSaveButton().realClick();
});

When('I input {string} on create template modal', (templateName: string) => {
  manageMinisite.elements.addTemplateNameInput().click().clear().type(templateName, { force: true });
});

When('I click on Add Button on create template modal', () => {
  manageMinisite.elements.addTemplateButton().realClick();
});

Then('{string} Message is displayed', (message: string) => {
  manageMinisite.validateSpecificSnackbarMessage(message);
});

When('I select {string} on template dropdown', (templateName: string) => {
  manageMinisite.elements.templateDropdown().select(templateName);
});

When('I click on load template button', () => {
  manageMinisite.elements.templateLoadButton().should('be.visible').should('not.be.disabled').wait(1000).realClick();
});

Then('I should see on Menu background color have {string} value, on Top Image allignment have {string} value', (color: string, allgin: string) => {
  manageMinisite.elements.topImageAllignmentDropdown().should('have.value', allgin);
  manageMinisite.elements.menuBackgroundColorInput().should('have.value', color);
});

When('I input {string} on Title font size input', (fontSize: string) => {
  manageMinisite.elements.tittleFontSizeInput().clear().type(fontSize);
});

When('I click on Update an existing template', () => {
  manageMinisite.elements.updateExistTemplateButton().click();
});

When('I select {string} on template dropdown on modal dialog', (templateName: string) => {
  manageMinisite.elements.modalTemplateDropdown().select(templateName, { force: true });
});

When('I click on update button on modal dialog', () => {
  manageMinisite.elements.modalUpdateButton().click();
});

When('I click on Delete template button', () => {
  manageMinisite.elements.templateDeleteButton().click();
});

Then('I should see the template name {string} not exist on template dropdown', (templateName: string) => {
  manageMinisite.elements.modalTemplateDropdown().contains(templateName).should('not.exist');
});

When('I click on layout Tab', () => {
  manageMinisite.elements.layoutTab().click();
  eventEmail.loadIframe();
});

When('I click on form Tab', () => {
  scribeForm.element.formTab().click();
});
