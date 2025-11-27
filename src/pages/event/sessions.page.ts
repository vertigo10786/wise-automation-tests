import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import dayjs from 'dayjs';

class EventSessions {
  element = {
    placeInput: () => cy.get('[data-cy="places-input"]'),
    sessionTable: () => cy.get('[data-cy="session-table"] tr'),
    addSessionGroupButton: () => cy.get('[data-cy="add-session-group-button"]'),
    sessionGroupNameBlock: () => cy.get('[data-cy="session-group-name"]'),
    allowSessionSubcriptionInput: () => cy.get('[data-cy="allow-session-subscription-input"]'),
    frNameInput: () => cy.get('[data-cy="name-fr-input"]'),
    deNameInput: () => cy.get('[data-cy="name-de-input"]'),
    enNameInput: () => cy.get('[data-cy="name-en-input"]'),
    itNameInput: () => cy.get('[data-cy="name-it-input"]'),
    frLabelInput: () => cy.get('[data-cy="label-fr-input"]'),
    deLabelInput: () => cy.get('[data-cy="label-de-input"]'),
    enLabelInput: () => cy.get('[data-cy="label-en-input"]'),
    itLabelInput: () => cy.get('[data-cy="label-it-input"]'),
    sessionCategoriesDropdown: () => cy.get('[data-cy="session-category-select"]'),
    registerFormFirstNameInput: () => cy.get('#sq_100i'),
    registerFormLastNameInput: () => cy.get('#sq_101i'),
    registerFormEmailInput: () => cy.get('#sq_102i'),
    registerFormCompanyInput: () => cy.get('#sq_103i'),
    registerFromValidateButton: () => cy.get('[data-cy="subscribe-form-button"]'),
    completeMessage: () => cy.get('h1[data-test="form-completed-message"]'),
    sessionRow: () => cy.get('.session-group-line'),
    sessionTab: () => cy.get('[data-cy="session-tab"]'),
    delegateFirstnameInput: () => cy.get('#sq_108i'),
    delegateLastnameInput: () => cy.get('#sq_109i'),
    delegateEmailInput: () => cy.get('#sq_110i'),
    delegateCompanyInput: () => cy.get('#sq_111i'),
    preSubscriptionRegisteredMessage: () => cy.get('#recap-delegate-form-info'),
    participationField: () => cy.get('[data-cy="participated_session"]'),
    reservedField: () => cy.get('[data-cy="“reserved-field”"]'),
    remainingPlaceField: () => cy.get('[data-cy="remaining-places-field"]'),
    timetableTab: () => cy.get('[data-cy="timetable-tab"]'),
    colorField: () => cy.get('ul[role="listbox"]'),
    weekViewButton: () => cy.get('button.fc-timeGridWeek-button'),
    timelineField: () => cy.get('.fc-event-main'),
    nextButton: () => cy.get('button.fc-next-button'),
    prevButton: () => cy.get('button.fc-prev-button'),
    todayButton: () => cy.get('button.fc-today-button'),
    activeWaitinglistCheckbox: () => cy.get('[data-cy="is-waiting-list-checkbox"]'),
    sessionWaitinglistSection: () => cy.get('[data-test^="guest-session-waiting_list-"]'),
    greySection: () => cy.get('tr.bg-grey'),
    sessionSection: () => cy.get('div.sessions-form'),
    warningMessage: () => cy.get('div.alert-warning')
  };

  verifyMandatoryLabelInput() {
    this.element.frLabelInput().clear().blur();
    this.element.deLabelInput().clear().blur();
    this.element.enLabelInput().clear().blur();
    this.element.itLabelInput().clear().blur();
    cy.clickElement('[data-cy="create-session-button"]')
    this.element.enLabelInput().parent().find('.help-block').should('be.visible').and('contain.text', 'This field is required');
    this.element.frLabelInput().parent().find('.help-block').should('be.visible').and('contain.text', 'This field is required');
    this.element.deLabelInput().parent().find('.help-block').should('be.visible').and('contain.text', 'This field is required');
    this.element.itLabelInput().parent().find('.help-block').should('be.visible').and('contain.text', 'This field is required');
  }

  inputLabelInput(label: string) {
    this.element.frLabelInput().clear().type(label);
    this.element.deLabelInput().clear().type(label);
    this.element.enLabelInput().clear().type(label);
    this.element.itLabelInput().clear().type(label);
  }

  inputNameInput(name: string) {
    this.element.frNameInput().clear().type(name);
    this.element.enNameInput().clear().type(name);
    this.element.deNameInput().clear().type(name);
    this.element.itNameInput().clear().type(name);
  }

  inputNameAndLabelInput(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.frNameInput().clear().type(item.nameFr);
      this.element.deNameInput().clear().type(item.nameDe);
      this.element.enNameInput().clear().type(item.nameEn);
      this.element.itNameInput().clear().type(item.nameIt);
      this.element.frLabelInput().clear().type(item.labelFr);
      this.element.deLabelInput().clear().type(item.labelDe);
      this.element.enLabelInput().clear().type(item.labelEn);
      this.element.itLabelInput().clear().type(item.labelIt);
    });
  }

  inputSessionField(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.enNameInput().clear().type(item.nameEn);
      this.element.enLabelInput().clear().type(item.labelEn);
    });
  }

  inputRegisterFormInputFiled(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.registerFormFirstNameInput().clear().type(item.firstName);
      this.element.registerFormLastNameInput().clear().type(item.lastName);
      this.element.registerFormEmailInput().clear().type(item.email);
      this.element.registerFormCompanyInput().clear().type(item.company);
    });
  }

  inputDelegateInput(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.element.delegateFirstnameInput().type(item.firstName);
      this.element.delegateLastnameInput().type(item.lastName);
      this.element.delegateEmailInput().type(item.email);
      this.element.delegateCompanyInput().type(item.company);
    });
  }

  validateDisplaySessionLabel(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      cy.get(`[data-cy="${item.reserved}"]`).should('exist');
      cy.get(`[data-cy="${item.participated}"]`).should('exist');
    });
  }

  InputStripeCheckoutInput(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      cy.get('#email').type(item.email);
      cy.get('#cardNumber').type(item.cardInformation);
      cy.get('#cardExpiry').type(item.expiredDate);
      cy.get('#cardCvc').type(item.cardCvc);
      cy.get('#billingName').type(item.billingName);
    });
  }

  clickTimeFrame(hour: number) {
    const timePlus4Hours = dayjs().add(hour, 'hour').startOf('hour').format('HH:00');
    cy.get('td.fc-timegrid-slot-label').contains(timePlus4Hours).parent().parent().parent().find('td.fc-timegrid-slot-lane').click();
  }

  validateDisplaySessionDateTime(sessionName: string, dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      const date = dayjs().add(parseInt(item.startDate), 'day').format('DD/MM/YYYY');
      const endDate = dayjs().add(parseInt(item.endDate), 'day').format('DD/MM/YYYY');
      eventSession.element
        .sessionTable()
        .contains(sessionName)
        .parent()
        .parent()
        .find('span[data-test="session-dates"]')
        .invoke('text')
        .should((text) => {
          const [start, end] = text.split('-');
          expect(start.trim()).to.include(date);
          expect(start.trim()).to.include(item.startTime);
          expect(end.trim()).to.include(endDate);
          expect(end.trim()).to.include(item.endTime);
        });
    });
  }

  validateDisplayedSubscribeFormDateTime(sessionName: string, dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      const date = dayjs().add(parseInt(item.startDate), 'day').format('DD/MM/YYYY');
      const endDate = dayjs().add(parseInt(item.endDate), 'day').format('DD/MM/YYYY');
      this.element
        .sessionRow()
        .contains(sessionName)
        .parent()
        .find('span.session-date-item')
        .invoke('text')
        .should((text) => {
          const [start, end] = text.split('-');
          expect(start.trim()).to.include(date);
          expect(start.trim()).to.include(item.startTime);
          expect(end.trim()).to.include(endDate);
          expect(end.trim()).to.include(item.endTime);
        });
    });
  }

  validateDisplayArrowButton() {
    this.element.nextButton().should('be.visible');
    this.element.prevButton().should('be.visible');
    this.element.todayButton().should('be.visible');
  }

  dragSession(name1: string, name2: string) {
    this.element.sessionTable().find('td').contains(name1).parent().as('a');
    this.element.sessionTable().find('td').contains(name2).as('b');
    cy.get('@a').drag('@b');
  }

  validateDisplayedWarningMessage(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      cy.get('p.warning-delete-txt').contains(Cypress.env(item.content)).should('be.visible');
    });
  }
}

export const eventSession = new EventSessions();
