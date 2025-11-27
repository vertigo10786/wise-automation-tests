import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import dayjs from 'dayjs';

class EventA {
  elements = {
    eventButton: () => cy.get('[data-cy="event-button"]'),
    addEventButton: () => cy.get('[data-cy="event-add-button"]'),
    onsiteEvent: () => cy.get('[data-cy="onsite-event"]'),
    hybridEvent: () => cy.get('[data-cy="hybrid-event"]'),
    virtualEvent: () => cy.get('[data-cy="virtual-event"]'),
    nextButton: () => cy.get('[data-cy="next-button"]'),
    frLanguageCheckbox: () => cy.get('[data-cy="language-checkbox-fr"]'),
    deLanguageCheckbox: () => cy.get('[data-cy="language-checkbox-de"]'),
    enLanguageCheckbox: () => cy.get('[data-cy="language-checkbox-en"]'),
    itLanguageCheckbox: () => cy.get('[data-cy="language-checkbox-it"]'),
    frNameInput: () => cy.get('input[dusk="event-title-fr"]'),
    frDescriptionInput: () => cy.get('textarea[name="formDescriptionfr"]'),
    addressInput: () => cy.get('input[dusk="event-address"]'),
    startDateInput: () => cy.get('[data-cy="start-date-input"]'),
    endDateInput: () => cy.get('[data-cy="end-date-input"]'),
    startTimeInput: () => cy.get('[data-cy="start-time"]'),
    endTimeInput: () => cy.get('[data-cy="end-time"]'),
    startDateField: () => cy.get('[data-cy="start-date-field"]'),
    timeSelect: () => cy.get('.select-list'),
    endDateField: () => cy.get('[data-cy="end-date-field"]'),
    typeDropdown: () => cy.get('[data-cy="type-dropdown"]'),
    subscriptDeadlineInput: () => cy.get('[data-cy="subsription-dealine-input"]'),
    deadlineTimeInput: () => cy.get('[data-cy="deadline-time"]'),
    subscriptionDeadlineField: () => cy.get('[data-cy="subscription-deadline"]'),
    unsubscriptionDeadlineDateInput: () => cy.get('[data-cy="unscription-deadline-input"]'),
    unsubscriptionDeadlineTimeInput: () => cy.get('[data-cy="unscription-deadline-time"]'),
    unsubscriptionDeadlineField: () => cy.get('[data-cy="unsubscription-deadline"]'),
    errorMessage: () => cy.get('[data-cy="unsubscription-deadline"]').find('.error-message'),
    guestCategoriesCheckbox: () => cy.get('[data-cy="guest-category-checkbox"]'),
    addGuestCategoriesButton: () => cy.get('[data-cy="add-guest-categories-button"]'),
    guestCategoriesInput: () => cy.get('[data-cy="new-category-input"]'),
    newCreateCategories: () => cy.get('[data-cy="new-created-categories"]'),
    eventPublicCheckbox: () => cy.get('[data-cy="event-public-checkbox"]'),
    nameField: () => cy.get('[data-cy="name-field"]'),
    nextStepButton: () => cy.get('[data-cy="next-step-button"]'),
    pageBody: () => cy.get('body'),
    deNameInput: () => cy.get('input[dusk="event-title-de"]'),
    deDescriptionInput: () => cy.get('textarea[name="formDescriptionde"]'),
    enNameInput: () => cy.get('input[dusk="event-title-en"]'),
    itNameInput: () => cy.get('input[dusk="event-title-it"]'),
    enDescriptionInput: () => cy.get('textarea[name="formDescriptionen"]'),
    finishedTab: () => cy.get('[data-cy="finish-tab"]'),
    moderatorDropdown: () => cy.get('[data-cy="moderator-dropdown"]').find('select'),
    WorkflowApprovalCheckbox: () => cy.get('[data-cy="approval-workflow"]'),
    notificationManagerCheckbox: () => cy.get('[data-cy="notification-manager-checkbox"]'),
    notificationMessage: () => cy.get('.notification-message'),
    limitReachedMessage: () => cy.get('div.alert-event-full'),
    statisticSection: () => cy.get('[data-cy="statistics-section"]'),
    scheduleJobSection: () => cy.get('[data-cy="schedule-job-section"]'),
    surveyResultSection: () => cy.get('[data-cy="survey-result"]'),
    onlineInput: () => cy.get('input[dusk="event-online-payment-type"]'),
    onlineCompanyInput: () => cy.get('[data-cy="online-company-input"]').find('input'),
    postalAddressInput: () => cy.get('[data-cy="online-postal-address-input"]').find('input'),
    filterDropdown: () => cy.get('[data-cy="filter-type-dropdown"]'),
    toogleButton: () => cy.get('.vue-js-switch'),
    managerDropdown: () => cy.get('[data-cy="manager-dropdown"]'),
    waitinglistToogle: () => cy.get('[data-cy="waiting-list-mode"] .btn'),
    groupFilterButton: () => cy.get('[data-cy="filter-by-group"]'),
    categoryFilterButton: () => cy.get('[data-cy="filter-by-category"]'),
    groupColumn:() => cy.get('[data-cy="group-block"]'),
  };

  validateDisplayedEventType() {
    this.elements.onsiteEvent().should('be.visible');
    this.elements.hybridEvent().should('be.visible');
    this.elements.virtualEvent().should('be.visible');
  }

  validateDisplayedRequiredField() {
    this.elements.nameField().should('exist');
    this.elements.addressInput().should('be.visible');
    this.elements.startDateInput().should('be.visible');
    this.elements.endDateInput().should('be.visible');
    this.elements.typeDropdown().should('be.visible');
  }

  validateRequiredField() {
    this.elements.nameField().should('exist');
    this.elements.startDateInput().should('be.visible');
    this.elements.endDateInput().should('be.visible');
    this.elements.typeDropdown().should('be.visible');
  }

  validateDisplayedLanquageField() {
    this.elements.frLanguageCheckbox().should('be.visible');
    this.elements.deLanguageCheckbox().should('be.visible');
    this.elements.enLanguageCheckbox().should('be.visible');
  }

  inputInformationInputField(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      const startDate = dayjs().add(parseInt(item.startDate), 'day').format('DD/MM/YYYY');
      const endDate = dayjs().add(parseInt(item.endDate), 'day').format('DD/MM/YYYY');
      this.elements.frNameInput().type(item.name);
      this.elements.deNameInput().type(item.name);
      this.elements.enNameInput().type(item.name);
      this.elements.itNameInput().type(item.name);
      this.elements.frDescriptionInput().type(item.description);
      this.elements.deDescriptionInput().type(item.description);
      this.elements.enDescriptionInput().type(item.description);
      this.elements.addressInput().type(item.address);
      this.elements.startDateInput().clear().type(startDate);
      this.elements.endDateInput().clear().type(endDate);
      this.elements.startTimeInput().click();
      this.elements
        .startDateField()
        .find('.drop-down')
        .within(() => {
          this.elements.timeSelect().contains(+item.startTime).click();
        });
      this.elements.pageBody().click(1000, 1000); // To hide start time Dropdown //
      this.elements.endTimeInput().click();
      this.elements
        .endDateField()
        .find('.drop-down')
        .within(() => {
          this.elements.timeSelect().contains(+item.endTime).click();
        });
      this.elements.pageBody().click(1000, 1000); // To hide End time Dropdown //
    });
  }

  inputSimpleInformationInputField(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      const startDate = dayjs().add(parseInt(item.startDate), 'day').format('DD/MM/YYYY');
      const endDate = dayjs().add(parseInt(item.endDate), 'day').format('DD/MM/YYYY');
      this.elements.enNameInput().type(item.name);
      this.elements.enDescriptionInput().type(item.description);
      this.elements.addressInput().type(item.address);
      this.elements.startDateInput().clear().type(startDate);
      this.elements.endDateInput().clear().type(endDate);
      this.elements.startTimeInput().click();
      this.elements
        .startDateField()
        .find('.drop-down')
        .within(() => {
          this.elements.timeSelect().contains(+item.startTime).click();
        });
      this.elements.pageBody().click(1000, 1000); // To hide start time Dropdown //
      this.elements.endTimeInput().click();
      this.elements
        .endDateField()
        .find('.drop-down')
        .within(() => {
          this.elements.timeSelect().contains(+item.endTime).click();
        });
      this.elements.pageBody().click(1000, 1000); // To hide End time Dropdown //
    });
  }

  inputCompanyTimeField(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      const startDate = dayjs().add(parseInt(item.startDate), 'day').format('YYYY-MM-DD');
      const endDate = dayjs().add(parseInt(item.endDate), 'day').format('YYYY-MM-DD');
      console.log('Startday:',startDate)
      this.elements.startDateInput().clear().type(startDate);
      this.elements.endDateInput().clear().type(endDate);
      cy.get('[data-cy="start-time-input"]').type(item.startTime);
      this.elements.pageBody().click(1000, 1000); // To hide start time Dropdown //
      cy.get('[data-cy="end-time-input"]').type(item.endTime);
      this.elements.pageBody().click(1000, 1000); // To hide End time Dropdown //
    })
  }

  selectOptionTypeDropdown(option: string) {
    this.elements.filterDropdown().select(option, { force: true });
  }

  inputSubscriptionDeadlineDate(deadline: number) {
    const date = dayjs().add(deadline, 'day').format('DD/MM/YYYY');
    this.elements.subscriptDeadlineInput().clear().type(date);
  }

  inputSubscriptionDeadlineTime(time: string) {
    this.elements.deadlineTimeInput().click();
    this.elements
      .subscriptionDeadlineField()
      .find('.drop-down')
      .within(() => {
        this.elements.timeSelect().contains(+time).click({ force: true });
      });
    this.elements.pageBody().click(1000, 1000); // To hide unsubscription deadline time dropdown //
  }

  inputUnsubscriptionDeadlineDate(deadline: number) {
    const date = dayjs().add(deadline, 'day').format('DD/MM/YYYY');
    this.elements.unsubscriptionDeadlineDateInput().scrollIntoView({ offset: { top: 150, left: 0 } });
    this.elements.unsubscriptionDeadlineDateInput().clear().type(date);
  }

  inputUnsubscriptionDeadlineTime(time: string) {
    this.elements.unsubscriptionDeadlineTimeInput().click();
    this.elements
      .unsubscriptionDeadlineField()
      .find('.drop-down')
      .within(() => {
        this.elements.timeSelect().contains(+time).click({ force: true });
      });
    this.elements.pageBody().click(1000, 1000); // To hide unsubscription deadline time dropdown //
  }

  validateDisplayedDeInput() {
    this.elements.deNameInput().should('be.visible');
    this.elements.deDescriptionInput().should('be.visible');
  }

  validateDisplayedEnInput() {
    this.elements.enNameInput().should('be.visible');
    this.elements.enDescriptionInput().should('be.visible');
  }

  validateHiddenEnLanguageInput() {
    this.elements.enNameInput().should('not.exist');
    this.elements.enDescriptionInput().should('not.exist');
  }

  validateHiddenDeLanguageInput() {
    this.elements.deNameInput().should('not.exist');
    this.elements.deDescriptionInput().should('not.exist');
  }

  validateDisplayedEventDashboard() {
    this.elements.statisticSection().should('be.visible');
    this.elements.scheduleJobSection().should('be.visible');
    this.elements.surveyResultSection().should('be.visible');
  }

  activeAdvanceMode() {
    cy.wait(2000);
    cy.get('.toggle-container')
      .should('be.visible')
      .should('not.be.disabled')
      .then(($label) => {
        if ($label.attr('aria-checked') === 'false') {
          cy.wrap($label).click();
        } else {
        }
      });
  }

  activeSimpleMode() {
    cy.get('.toggle-container')
      .should('be.visible')
      .should('not.be.disabled')
      .then(($label) => {
        if ($label.attr('aria-checked') === 'true') {
          cy.wrap($label).click();
        } else {
          return;
        }
      });
  }

  validateDisplayGroupFilter(data: DataTable) {
    data.hashes().forEach((item) => {
      cy.get('#filter-form').contains(item.groupName).should('be.visible');
    });
  }

  validateDisplayCategoryFilter(data: DataTable) {
    data.hashes().forEach((item) => {
      cy.get('[data-cy="filter-by-category"]').find('#filter-form').contains(item.categories).should('be.visible');
    });
  }
}

export const eventA = new EventA();
