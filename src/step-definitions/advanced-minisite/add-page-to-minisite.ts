import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { manageMinisite } from 'src/pages/advaned-mini-wedsite/manage-minisite.page';

When('I click on Add Page button', () => {
   manageMinisite.elements.addPageButton().click();
});

When('I choose {string} option on page language dropdown', (language: string) => {
   manageMinisite.elements.languageDropdown().contains(language).click();
});

When('I choose {string} option on edit language dropdown where page name {string}', (language: string, name: string) => {
   manageMinisite.elements.pageSection().scrollIntoView().contains(name).parents('td').find('.dropdown-menu').contains(language).click({ force: true });
});

When('I input {string} on Name input', (name: string) => {
   manageMinisite.elements.nameInput().type(name);
});

When('I choose {string} on page content type dropdown', (type: string) => {
   manageMinisite.choosePageType(type);
});

When('I click on save button', () => {
   manageMinisite.elements.pageSaveButton().click();
});

When('I input {string} on page content', (content: string) => {
   manageMinisite.inputPageContent(content);
});

Then('I should see a new page with name {string} is created with {string} type and language {string}', (name: string, type: string, language: string) => {
   manageMinisite.validateDisplayCreatedPage(name, type, language);
});

When('I click on Edit properties button where minisite page with name {string}', (name: string) => {
   manageMinisite.elements.pageSection().scrollIntoView().contains(name).parents('td').find('button[type="button"]').click();
});

When('I click on minisite page with name {string}', (name: string) => {
   manageMinisite.elements.pageSection().scrollIntoView().contains(name).invoke('removeAttr', 'target').click();
});

Then('I should see {string} note is displayed', (note: string) => {
   manageMinisite.elements.successNote().scrollIntoView().contains(note).should('be.visible');
});

Then('I should see on Page Content have value {string}', (value: string) => {
   manageMinisite.validatePageContentValue(value);
});

When('I click on delete button where minisite page with name {string}', (pageName: string) => {
   manageMinisite.elements.pageSection().contains(pageName).parents('td').find('button[type="submit"]').eq(0).click();
});

Then('I should see page with name {string} not exist on page section', (pageName: string) => {
   manageMinisite.elements.pageSection().contains(pageName).should('not.exist');
});
