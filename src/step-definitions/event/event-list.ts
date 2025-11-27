import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { eventA } from 'src/pages/event/eventA.page';
import { minisiteStep } from 'src/pages/event/minisite-step';

Then('I see a current event is displayed on Curent Feature Tab with following field', (dataTable: DataTable) => {
  minisiteStep.validateDisplayedCurrentTab(dataTable);
});

When('I click on Finished Tab', () => {
  eventA.elements.finishedTab().click();
});

Then('I should see an old event name is displayed with following field', (dataTable: DataTable) => {
  minisiteStep.validateDisplayedFinishedTab(dataTable);
});

When('I click on Duplicate button where event name {string}', (eventName: string) => {
  minisiteStep.elements.eventListSection().contains(eventName).parents('tr').find('[data-cy="event-duplicate-button"]').click();
});

Then('I should see a new event is create with name {string}', (eventName: string) => {
  minisiteStep.elements.eventListSection().contains(eventName).should('exist');
});

When('I click on edit button where event name {string}', (eventName: string) => {
  minisiteStep.elements.eventListSection().contains(eventName).parents('tr').find('[data-cy="event-edit-button"]').click();
});

Then('The new event with name {string} is displayed in the Event table', (eventName: string) => {
  minisiteStep.elements.eventListSection().contains(eventName).should('be.visible');
});

When('I click on Delete button where event name {string}', (eventName: string) => {
  minisiteStep.elements.eventListSection().contains(eventName).parents('tr').find('[data-cy="event-delete-button"]').click();
});

Then('The event with name {string} is no longer displayed in the event table', (eventName: string) => {
  minisiteStep.elements.eventListSection().contains(eventName).should('not.exist');
});

When('I input {string} on name input', (eventName: string) => {
  eventA.elements.frNameInput().clear().realType(eventName);
  eventA.elements.deNameInput().clear().realType(eventName);
  eventA.elements.enNameInput().clear().realType(eventName);
});

Then('I should see the dashboard displayed with Event information, Statistics field, Scheduled emails field, Webex Event field', () => {
  eventA.validateDisplayedEventDashboard();
});

When('I click on Filter by group Button', () => {
  cy.clickElement('[data-cy="filter-by-group"]');
});

When('I click on Filter by category Button', () => {
  cy.clickElement('[data-cy="filter-by-category"]');
});

Then('The list of group is displayed with below information', (data: DataTable) => {
  eventA.validateDisplayGroupFilter(data);
});

When('I check on checkbox where group name {string}', (groupName: string) => {
  eventA.elements.groupFilterButton().parent().find('#filter-form').contains(groupName).parent().find('input[type="checkbox"]').check();
});

When('I uncheck on checkbox where group name {string}', (groupName: string) => {
  eventA.elements.groupFilterButton().parent().find('#filter-form').contains(groupName).parent().find('input[type="checkbox"]').uncheck();
});

Then('The list of categories is displayed with below information', (data: DataTable) => {
  eventA.validateDisplayCategoryFilter(data);
});

When('I check on checkbox where category name {string}', (groupName: string) => {
  eventA.elements.categoryFilterButton().find('#filter-form').contains(groupName).parent().find('input[type="checkbox"]').check();
});

When('I uncheck on checkbox where category name {string}', (groupName: string) => {
  eventA.elements.categoryFilterButton().find('#filter-form').contains(groupName).parent().find('input[type="checkbox"]').uncheck();
});

Then('I should see the Group Column is displayed on the event list', () => {
  eventA.elements.groupColumn().should('be.visible');
});