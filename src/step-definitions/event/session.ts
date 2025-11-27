import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { banner } from 'src/pages/configuration/banner.page';
import { eventSession } from 'src/pages/event/sessions.page';

When('I click on sessions item on left sidebar menu', () => {
  cy.clickElement('[data-cy="sessions-item"]');
});

When('I click on Add Sessions button', () => {
  cy.clickElement('[data-cy="add-session-button"]');
});

When('I input on input fields with following information', (dataTable: DataTable) => {
  eventSession.inputNameAndLabelInput(dataTable);
});

When('I input on session field with following information', (dataTable: DataTable) => {
  eventSession.inputSessionField(dataTable);
});

When('I input {string} on Place input', (number: string) => {
  eventSession.element.placeInput().clear().type(number);
});

When('I click on create new session button', () => {
  cy.clickElement('[data-cy="create-session-button"]');
});

Then('I should see a session with name {string} visible on session table', (name: string) => {
  eventSession.element.sessionTable().find('td').contains(name).scrollIntoView().should('be.visible');
});

When('I click on edit button where session name {string}', (sessionName: string) => {
  eventSession.element.sessionTable().contains(sessionName).parents('tr').find('[data-cy="session-edit-button"]').click();
});

When('I click on delete button where session name {string}', (sessionName: string) => {
  eventSession.element.sessionTable().contains(sessionName).parents('tr').find('[data-cy="session-delete-button"]').click();
});

Then('The session with name {string} not exist on session table', (sessionName: string) => {
  eventSession.element.sessionTable().contains(sessionName).should('not.exist');
});

When('I check on Mandatory sessions checkbox', () => {
  cy.clickElement('[data-cy="mandatory-sessions-checkbox"]');
});

When('I input {string} on Maximum subscriptions allowed input', (number: string) => {
  eventSession.element.allowSessionSubcriptionInput().type(number);
});

When('I check on Show Place Remaining checkbox', () => {
  cy.clickElement('[data-cy="show-place-remaining-checkbox"]');
});

When('I click on Save Sessions button', () => {
  cy.clickElement('[data-cy="session-control-save-button"]');
});

When('I click on Add session group button', () => {
  cy.clickElement('[data-cy="add-session-group-button"]');
});

When('I input {string} on Name fields', (name: string) => {
  eventSession.inputNameInput(name);
});

When('I click on Create new session category input', () => {
  cy.clickElement('[data-cy="create-session-group-button"]');
});

Then('I should see a new session group with name {string} on session group table', (name: string) => {
  eventSession.element.sessionGroupNameBlock().should('contain', name);
});

When('I click on edit button where session group name {string}', (groupName: string) => {
  eventSession.element.sessionGroupNameBlock().contains(groupName).parent().find('[data-cy="session-group-edit-button"]').click();
});

When('I click on delete button where session group name {string}', (groupName: string) => {
  eventSession.element.sessionGroupNameBlock().contains(groupName).parent().find('[data-cy="session-group-delete-button"]').click();
});

Then('The session group with name {string} not exist on session group table', (groupName: string) => {
  eventSession.element.sessionGroupNameBlock().contains(groupName).should('not.exist');
});

Then('I verify the Label inputs is mandatory', () => {
  eventSession.verifyMandatoryLabelInput();
});

When('I input {string} on label inputs', (label: string) => {
  eventSession.inputLabelInput(label);
});

When('I click on update session button', () => {
  cy.clickElement('[data-cy="create-session-button"]');
});

Then('I should see the label of session name {string} is changed to {string}', (sessionName: string, label: string) => {
  eventSession.element.sessionTable().contains(sessionName).parents('tr').find('td').eq(1).should('contain', label);
});

When('I select {string} Option on Sessions Categories Dropdown', (name: string) => {
  eventSession.element.sessionCategoriesDropdown().select(name);
});

When('I input on input field with following information', (dataTable: DataTable) => {
  eventSession.inputRegisterFormInputFiled(dataTable);
});

When('I check on the session name {string} on session field', (sessionName: string) => {
  eventSession.element.sessionRow().contains(sessionName).parents('tr.session-group-line').find('input[type="checkbox"]').check();
});


When('I check on the session companion name {string} on session field', (sessionName: string) => {
  eventSession.element.sessionRow().contains(sessionName).parents('tr.session-group-line').find('input[type="checkbox"]').eq(1).check();
});

When('I click on validate button on register form', () => {
  eventSession.element.registerFromValidateButton().scrollIntoView().find('span').should('be.visible');
  eventSession.element.registerFromValidateButton().scrollIntoView().should('not.be.disabled').invoke('removeAttr', 'target').wait(500).realClick().wait(1000);
});

Then('The Validate Button is disabled', () => {
  eventSession.element.registerFromValidateButton().should('have.attr', 'disabled');
});

Then('The session checkbox where session {string} is disabled', (sessionName: string) => {
  eventSession.element.sessionRow().contains(sessionName).parents('tr').find('input[type="checkbox"]').should('have.attr', 'disabled');
});

When('I check on Active the waitinglist checkbox on session form', () => {
  eventSession.element.activeWaitinglistCheckbox().check();
});

Then('I should see a complete message is displayed', () => {
  eventSession.element.completeMessage().should('be.visible');
});

Then('{string} notification message is visible', (message: string) => {
  eventSession.element.completeMessage().should('contain', message);
});

Then('I should see the Session Tab next to Email tab in Guest detail is visible', () => {
  eventSession.element.sessionTab().should('be.visible');
});

When('I click on Session Tab', () => {
  // eventSession.element.sessionTab().click();
  cy.clickElement('[data-cy="session-tab"]');
});

When('I click on validate button', () => {
  cy.clickElement('[data-cy="validate-button"]');
});

When('I input on delegate input field with following information', (datatable: DataTable) => {
  eventSession.inputDelegateInput(datatable);
});

Then('I should see a success Pre-subscription registered message visible', () => {
  eventSession.element.preSubscriptionRegisteredMessage().should('be.visible');
});

Then('I should see session label displayed with below field', (dataTable: DataTable) => {
  eventSession.validateDisplaySessionLabel(dataTable);
});

Then('I should see remaining places field visible', () => {
  eventSession.element.remainingPlaceField().should('be.visible');
});

When('I input on checkput stripe page fields with below information', (dataTable: DataTable) => {
  eventSession.InputStripeCheckoutInput(dataTable);
});

When('I click on Pay button', () => {
  cy.clickElement('div.SubmitButton-IconContainer');
});

Then('I should see the timetable tab is visible', () => {
  eventSession.element.timetableTab().should('be.visible');
});

Then('I should see the add session group button is visible', () => {
  eventSession.element.addSessionGroupButton().should('be.visible');
});

When('I click on Timetable Tab on session section', () => {
  // eventSession.element.timetableTab().click();
  cy.clickElement('[data-cy="timetable-tab"]');
});

Then('The add session group button is not exist', () => {
  eventSession.element.addSessionGroupButton().should('not.exist');
});

When('I select on yellow color', () => {
  eventSession.element.colorField().first().find('li').filter('[style="background: rgb(252, 220, 0);"]').click();
});

Then('I should see the Yellow color is selected', () => {
  banner.element
    .colorField()
    .last()
    .find('li')
    .filter('[style="background: rgb(255, 255, 255);"]')
    .within(() => {
      banner.element.dotElement().should('exist');
    });
});

When('I click on add Date time button', () => {
  cy.clickElement('[data-cy="datetime-add-button"]');
});

Then('I should see the Week view is the default view', () => {
  eventSession.element.weekViewButton().should('have.class', 'fc-button-active');
});

When('I select Day view', () => {
  cy.clickElement('button.fc-timeGridDay-button');
});

When('I click on {string} date and time', (hour: number) => {
  eventSession.clickTimeFrame(hour);
});

When('I click on add button on session modal', () => {
  cy.clickElement('[data-cy="update-session-button"]');
});

Then('A session with name {string} is visibile', (name: string) => {
  eventSession.element.timelineField().should('contain', name);
});

Then('The session displays the color of the Session Categories that the user selected earlier', () => {
  eventSession.element.timelineField().parent().should('have.css', 'background-color', 'rgb(252, 220, 0)');
});

Then('The Dates Columns where {string} session is displayed with following field', (sessionName: string, dataTable: DataTable) => {
  eventSession.validateDisplaySessionDateTime(sessionName, dataTable);
});

When('I click on session with name {string} on Timetable', (sessionName: string) => {
  eventSession.element.timelineField().contains(sessionName).click();
});

When('I click on Delete buton on session modal', () => {
  cy.clickElement('[data-cy="delete-session-button"]');
});

When('I click on confirm delete button on delete session modal', () => {
  cy.clickElement('[data-cy="confirm-delete-button"]');
});

Then('A session with name {string} is removed', (sessionName: string) => {
  eventSession.element.timelineField().contains(sessionName).should('not.exist');
});

Then('The Next, Prevous, Today button is visibile', () => {
  eventSession.validateDisplayArrowButton();
});

Then('The session with name {string} should include with below datetime field', (sessionName: string, dataTable: DataTable) => {
  eventSession.validateDisplayedSubscribeFormDateTime(sessionName, dataTable);
});

When('I click on the {string} session and drag them to {string} session', (name1: string, name2: string) => {
  eventSession.dragSession(name1, name2);
});

Then('The {string} session is displayed above the {string} session', (name1: string, name2: string) => {
  cy.wait(1000); // Wait to Drag //
  eventSession.element.sessionTable().filter('.item').find('td').first().should('contain', name2);
});

Then('I should see the {string} session not be dropped', (name: string) => {
  cy.wait(1000); // Wait to Drag //
  eventSession.element
    .sessionTable()
    .filter('.item')
    .find('td')
    .contains(new RegExp('^' + name + '$'))
    .should('have.attr', 'data-id', '4');
});

When('I click on the {string} session categories and drag them to {string} session categories', (group1: string, group2: string) => {
  eventSession.element.sessionGroupNameBlock().contains(group1).parent().drag('div[data-id="4"]');
});

Then('The {string} session categories sucessfull dragged to {string} session categories', (group1: string, group2: string) => {});

Then('The warning message is displayed  with below content', (dataTable: DataTable) => {
  eventSession.validateDisplayedWarningMessage(dataTable);
});

When('I check on the session name {string} on session waiting list', (session: string) => {
  eventSession.element.greySection().contains(session).parents('tr.bg-grey').find('[data-cy="session-checkbox"]').check();
});

Then('The Actice the Waitinglist is disabled', () => {
  eventSession.element.activeWaitinglistCheckbox().should('have.attr', 'disabled');
});

Then('I should see the Grey section displayed underneath the session', () => {
  eventSession.element.greySection().should('exist');
});

Then('The session watinglist section is displayed at the end of the table', () => {
  eventSession.element.sessionWaitinglistSection().first().scrollIntoView().should('exist');
});

Then('The Number on Waiting list is visible on session section', () => {
  eventSession.element.sessionTable().find('th').should('contain', 'Number on waiting list');
});

Then('I should see the Subscribed block where Session {string} have value {string}', (session: string, value: string) => {
  eventSession.element.sessionTable().find('td').contains(session).scrollIntoView().parents('tr').find('td').eq(6).should('contain', value);
});

Then('I should see the Number on waitinglist block where Session {string} have value {string}', (session: string, value: string) => {
  eventSession.element.sessionTable().find('td').contains(session).scrollIntoView().parents('tr').find('td').eq(5).should('contain', value);
});

Then('The active waitinglist checkbox on session form is not exist', () => {
  eventSession.element.activeWaitinglistCheckbox().should('not.exist');
});

Then('The Edit Button, Delete button where session name {string} not exist', (sessionName: string) => {
  eventSession.element.sessionTable().contains(sessionName).parent().find('[data-cy="session-edit-button"]').should('not.exist');
  eventSession.element.sessionTable().contains(sessionName).parent().find('[data-cy="session-delete-button"]').should('not.exist');
});

Then('I should see a list of session is visible on session table with below information', (dataTable: DataTable) => {
  dataTable.hashes().forEach((item) => {
    eventSession.element.sessionTable().find('td').contains(item.session).scrollIntoView().should('be.visible');
  });
});

Then('The session section will be hidden for guest register', () => {
  eventSession.element.sessionSection().should('not.exist');
});

Then('The session name {string} is visible on session field', (sessionName: string) => {
  cy.get('section.sessions-select').contains(sessionName).should('be.visible');
});

Then('{string} the warning message is shown', (message:string) => {
  eventSession.element.warningMessage().contains(message).should('be.visible')
});