import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { groupConfiguration } from 'src/pages/configuration/configuration.page';

When('I click on group button on left menu sidebar', () => {
  groupConfiguration.element.groupItem().should('be.visible').should('not.be.disabled').realClick();
});

Then('I should see the group with name {string} is visible', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().should('contain', groupName);
});

Then('The {string} group cannot be deleted', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().contains(groupName).parent().find('[data-cy="delete-button"]').should('not.exist');
});

Then('The {string} group can be deleted', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().contains(groupName).parent().find('[data-cy="delete-button"]').should('exist');
});

When('I click on Create a new group button', () => {
  groupConfiguration.element.createNewGroupButton().click();
});

When('I input on group input with following field', (dataTable: DataTable) => {
  groupConfiguration.inputGroupInput(dataTable);
});

When('I click on Create a new group button on group create page', () => {
  groupConfiguration.element.createGroupButton().click();
});

Then('I should see a new group with name {string} is created', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().should('contain', groupName);
});

Then('I should see a new group is created with folowing field', (dataTable: DataTable) => {
  groupConfiguration.validateNewGroupCreated(dataTable);
});

When('I click on Edit button where group name {string}', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().contains(groupName).parent().find('[data-cy="group-edit-button"]').click();
});

When('I click on Update button on group edit page', () => {
  groupConfiguration.element.createGroupButton().click();
});

Then('I should see the group with name {string} is changed to {string}', (groupName: string, editGroup: string) => {
  groupConfiguration.element.groupNameBlock().should('contain', editGroup);
  groupConfiguration.element.groupNameBlock().contains(groupName).should('not.exist');
});

When('I click on Delete button where group name {string}', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().contains(groupName).parent().find('[data-cy="delete-button"]').click();
});

Then('The {string} group is removed', (deleteGroup: string) => {
  groupConfiguration.element.groupNameBlock().contains(deleteGroup).should('not.exist');
});

When('I click on User&Permisson button where group name {string}', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().contains(groupName).parent().find('[data-cy="users-permissions-btn"]').click();
});

When('I click on Manage Events Button where group name {string}', (groupName: string) => {
  groupConfiguration.element.groupNameBlock().contains(groupName).parent().find('[data-cy="manage-event-button"]').click();
});

When('I click on Group User button', () => {
  groupConfiguration.element.groupUserButton().click();
});

When('I click on Add Button on permission page', () => {
  groupConfiguration.element.addUserButton().first().click();
});

When('I check on checkbox where email', (dataTable: DataTable) => {
  groupConfiguration.checkEmailCheckbox(dataTable);
});

When('I click on Asign Button', () => {
  groupConfiguration.element.assignButton().click();
});

When('I select {string} on Role dropdown where email {string}', (option: string, email: string) => {
  groupConfiguration.element.userEmailBlock().contains(email).parent().find('[data-cy="role-user-dropdown"]').select(option);
});

Then('The user with email {string} is visible and have {string} Role', (email: string, role: string) => {
  groupConfiguration.element
    .userEmailBlock()
    .contains(email)
    .parent()
    .find('[data-cy="role-user-dropdown"] option:selected')
    .invoke('text')
    .then((text) => {
      expect(text.trim()).to.eq(role);
    });
});

When('I click on Save Button on change user role page', () => {
  groupConfiguration.element.addUserButton().last().click();
});

When('I check on select all checkbox', () => {
  groupConfiguration.element.selectAllCheckbox().check();
});

When('I input {string} on User Email input', (email: string) => {
  groupConfiguration.element.emailUserSearchInput().clear().type(email);
});

Then('I should see {string} user email is visible', (email: string) => {
  groupConfiguration.element.userEmailBlock().should('contain', email);
});

Then('I should see assign user is displayed with below field', (dataTable: DataTable) => {
  groupConfiguration.validateDisplayedAssignUser(dataTable);
});

Then('The Event name {string} is not exist', (event: string) => {
  cy.get('[data-cy="event-title-block"]').contains(event).should('not.exist');
});

Then('The Event name {string} is visible', (event: string) => {
  cy.get('[data-cy="event-title-block"]').contains(event).should('exist');
});

When('I click on edit button where event name {string} on group page', (eventName: string) => {
  cy.get('[data-cy="event-title-block"]').contains(eventName).parents('tr').find('[data-cy="event-edit-button"]').click();
});
