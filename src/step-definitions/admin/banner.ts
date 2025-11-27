import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { banner } from 'src/pages/configuration/banner.page';

When('I click on the Banner Item on menu item bar', () => {
  cy.clickElement('[data-cy="banner-item"]');
});

When('I click on the Create Message Buttton', () => {
  cy.clickElement('[data-cy="create-message-button"]');
});

When('I click on the Active Message Button', () => {
  cy.clickElement('[data-cy="activate-message-button"]');
});

Then('The start datetime field and the End datetime field are optional', () => {
  banner.verifyOptionalField();
});

Then('Default background color is Blue and text color is white', () => {
  banner.verifyDefaultColor();
});

When('I type {string} on English Message Input', (maxiumNumber: string) => {
  const mesage = maxiumNumber.repeat(8);
  banner.element.englishMessageInput().find('input').clear().type(mesage);
});

Then('{string} Error mesage appread below English Language Input', (errorMassage: string) => {
  banner.element.englishMessageInput().parent().find('span').should('contain', errorMassage);
});

When('I type {string} on French Message Input', (maxiumNumber: string) => {
  const mesage = maxiumNumber.repeat(8);
  banner.element.frenchMessageInput().find('input').clear().type(mesage);
});

Then('{string} Error mesage appread below French Language Input', (errorMassage: string) => {
  banner.element.frenchMessageInput().parent().find('span').should('contain', errorMassage);
});

When('I type {string} on German Message Input', (maxiumNumber: string) => {
  const mesage = maxiumNumber.repeat(8);
  banner.element.germanMessageInput().find('input').clear().type(mesage);
});

Then('{string} Error mesage appread below German Language Input', (errorMassage: string) => {
  banner.element.germanMessageInput().parent().find('span').should('contain', errorMassage);
});

When('I type {string} on Italian Message Input', (maxiumNumber: string) => {
  const mesage = maxiumNumber.repeat(8);
  banner.element.itatianMessageInput().find('input').clear().type(mesage);
});

Then('{string} Error mesage appread below Italian Language Input', (errorMassage: string) => {
  banner.element.itatianMessageInput().parent().find('span').should('contain', errorMassage);
});

When('I type {string} on Start date input', (startDate: string) => {
  banner.inputStartDate(startDate);
});

When('I type {string} on end date input', (endDate: string) => {
  banner.inputEndDate(endDate);
});

When('I type {string} on Banner Start date input', (startDate: string) => {
  banner.inputBannerStartDate(startDate);
});

When('I type {string} on Banner end date input', (endDate: string) => {
  banner.inputBannerEndDate(endDate);
});

Then('{string}. Message is displayed below Start Date Field', (message: string) => {
  banner.verifyDispplayStartDateErrroMassage(message);
});

Then('{string}. Message is displayed below End Date Field', (message: string) => {
  banner.verifyDisplayErrorMessageTime(message);
});

When('I type {string} on Start time Input', (time: number) => {
  banner.inputStartTimeInput(time);
});

When('I type {string} on End time input', (endTime: number) => {
  banner.inputEndTimeInput(endTime);
});

Then('I should see the Banner with {string} message is displayed', (message) => {
  banner.element.bannerField().should('be.visible').and('contain', message);
});

When('I click on Manage Message Button', () => {
  cy.clickElement('[data-cy="manage-message-button"]');
});

When('I click on Delete Message Button', () => {
  cy.clickElement('[data-cy="delete-message-button"]');
});

Then('I should see the banner is not visibile', () => {
  banner.element.bannerField().should('not.exist');
});