import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import dayjs from 'dayjs';

class MinisiteStep {
  elements = {
    paidTicketCheckbox: () => cy.get('[data-cy="paid-ticket-checkbox"]'),
    paymentField: () => cy.get('[data-cy="payment-type"]'),
    ticketPriceInput: () => cy.get('[data-cy="ticket-price-input"]'),
    manualInvoiceInput: () => cy.get('[data-cy="manual-invoice-input"]'),
    paidTicketField: () => cy.get('[data-cy="paid-ticket-field"]'),
    companyNameInput: () => cy.get('[data-cy="company-name-input"]'),
    addressInput: () => cy.get('[data-cy="company-address-input"]'),
    postalCodeInput: () => cy.get('[data-cy="postal-code-input"]'),
    bankIbanNumberInput: () => cy.get('[data-cy="iban-number-input"]'),
    countryDropdown: () => cy.get('[data-cy="country-dropdown"]'),
    minisiteNextButton: () => cy.get('[data-cy="minisite-next-step-button"]'),
    organizerFirstName: () => cy.get('[data-cy="organizer-firstname-input"]'),
    organizerLastName: () => cy.get('[data-cy="organizer-lastname-input"]'),
    organizerEmail: () => cy.get('[data-cy="organizer-email-input"]'),
    contactNextStepButton: () => cy.get('[data-cy="organizer-next-step-button"]'),
    summaryEventForm: () => cy.get('[data-cy="summary-form"]'),
    createEventButton: () => cy.get('[data-cy="event-create-event-button"]'),
    successEventLabel: () => cy.get('[data-cy="event-label"]'),
    summarySuccessCreateEvent: () => cy.get('[data-cy="summary-detail-form"]'),
    generalCancelButton: () => cy.get('[data-cy="general-cancel-button"]'),
    guestCancelButton: () => cy.get('[data-cy="guest-cancel-button"]'),
    minisiteCancelButton: () => cy.get('[data-cy="minisite-cancel-button"]'),
    organizerCancelButton: () => cy.get('[data-cy="organizer-cancel-button"]'),
    summaryCancelButton: () => cy.get('[data-cy="summary-cancel-button"]'),
    confirmModalButton: () => cy.get('[data-cy="confirm-modal-confirm-button"]'),
    eventListSection: () => cy.get('[data-cy="event-list-section"]'),
    groupDropown: () => cy.get('[data-cy="group-dropdown"]'),
    acknowledgeCheckbox: () => cy.get('[data-cy="two-factor-modal"]'),
  };

  validateSuccessCreateEvent(eventName: string, dataTable: DataTable) {
    this.elements.successEventLabel().should('contain', eventName);
    dataTable.hashes().forEach((item) => {
      const date = dayjs().add(parseInt(item.startDate), 'day').format('DD.MM.YYYY');
      const endDate = dayjs().add(parseInt(item.endDate), 'day').format('DD.MM.YYYY');
      this.elements.summarySuccessCreateEvent().find('tr').eq(0).should('contain', item.eventName);
      this.elements.summarySuccessCreateEvent().find('tr').eq(1).should('contain', item.eventDescription);
      this.elements.summarySuccessCreateEvent().find('tr').eq(4).should('contain', item.numberPlace);
      this.elements.summarySuccessCreateEvent().find('tr').eq(5).should('contain', item.maxCompanionGuest);
      this.elements.summarySuccessCreateEvent().find('tr').eq(7).should('contain', item.allowGuestModify);
      this.elements.summarySuccessCreateEvent().find('tr').eq(8).should('contain', item.type);
      this.elements.summarySuccessCreateEvent().find('tr').eq(10).should('contain', item.location);
      this.elements
        .summarySuccessCreateEvent()
        .find('tr')
        .eq(2)
        .find('td')
        .invoke('text')
        .should((text) => {
          expect(text.split('-')[0]).includes(date);
          expect(text.split('-')[0]).includes(item.startTime);
          expect(text.split('-')[1]).includes(endDate);
          expect(text.split('-')[1]).includes(item.endTime);
        });
    });
  }

  validateDisplayedSummaryEventInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.summaryEventForm().find('[data-cy="summary-public-event"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-public-event"]').find('p').scrollIntoView().should('contain', item.publicEvent);
      this.elements.summaryEventForm().find('[data-cy="summary-recapcha"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-recapcha"]').find('p').scrollIntoView().should('contain', item.recapcha);
      this.elements.summaryEventForm().find('[data-cy="summary-type"] > label').first().scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-type"]').first().scrollIntoView().should('contain', item.type);
      this.elements.summaryEventForm().find('[data-cy="summary-number-place"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-number-place"]').find('p').scrollIntoView().should('contain', item.numberOfPlace);
      this.elements.summaryEventForm().find('[data-cy="summary-max-companions-guest"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-max-companions-guest"]').find('p').scrollIntoView().should('contain', item.maxCompanionPerGuest);
      this.elements.summaryEventForm().find('[data-cy="allow-guest-modify"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="allow-guest-modify"]').find('p').scrollIntoView().should('contain', item.allowGuestModify);
    });
  }

  validateDisplaSummaryEventTime(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      const date = dayjs().add(parseInt(item.startDate), 'day').format('DD/MM/YYYY');
      const endDate = dayjs().add(parseInt(item.endingDate), 'day').format('DD/MM/YYYY');
      const deadlineDate = dayjs().add(parseInt(item.subscriptionDeadline), 'day').format('DD/MM/YYYY');
      const undeadlineDate = dayjs().add(parseInt(item.unsubscriptionDeadline), 'day').format('DD/MM/YYYY');
      this.elements.summaryEventForm().find('[data-cy="summary-start-date"]').find('p').scrollIntoView().should('contain', date);
      this.elements.summaryEventForm().find('[data-cy="summary-end-date"]').find('p').scrollIntoView().should('contain', endDate);
      this.elements.summaryEventForm().find('[data-cy="summary-subscription-deadline"]').find('p').scrollIntoView().should('contain', deadlineDate);
      this.elements.summaryEventForm().find('[data-cy="summary-unsubscription-deadline"]').find('p').scrollIntoView().should('contain', undeadlineDate);
    });
  }

  validateDisplayedSumarryEvent(eventName: string, dataTable: DataTable) {
    cy.get('.itemWithSeparator').should('contain', eventName);
    dataTable.hashes().forEach((item) => {
      this.elements.summaryEventForm().find('[data-cy="summary-event-type"] > label').should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-event-type"]').find('p').should('contain', item.eventType);
      this.elements.summaryEventForm().find('[data-cy="summary-event-name"] > label').should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-event-name"]').find('p').should('contain', item.eventName);
      this.elements.summaryEventForm().find('[data-cy="summary-description-event"] > label').should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-description-event"]').find('p').should('contain', item.eventDiscription);
      this.elements.summaryEventForm().find('[data-cy="summary-organizer-firstname"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-organizer-firstname"]').find('p').scrollIntoView().should('contain', item.organizerFirstName);
      this.elements.summaryEventForm().find('[data-cy="summary-organizer-lastname"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-organizer-lastname"]').find('p').scrollIntoView().should('contain', item.organizerLastName);
      this.elements.summaryEventForm().find('[data-cy="summary-organizer-email"] > label').scrollIntoView().should('be.visible');
      this.elements.summaryEventForm().find('[data-cy="summary-organizer-email"]').find('p').scrollIntoView().should('contain', item.organizerEmail);
    });
  }

  validateRequiredField() {
    this.elements.paymentField().should('exist');
    this.elements.ticketPriceInput().should('be.visible');
  }

  validateInvoiceAddressRequiredField() {
    this.elements.companyNameInput().should('be.visible');
    this.elements.addressInput().should('be.visible');
    this.elements.postalCodeInput().should('be.visible');
    this.elements.bankIbanNumberInput().should('be.visible');
    this.elements.countryDropdown().should('be.visible');
  }

  inputInvoiceAddressInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.companyNameInput().should('be.visible').type(item.companyName);
      this.elements.addressInput().should('be.visible').type(item.address);
      this.elements.postalCodeInput().type(item.postalCode);
      this.elements.bankIbanNumberInput().type(item.ibanNumber);
    });
  }

  inputContactInformation(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.organizerFirstName().type(item.firstName);
      this.elements.organizerLastName().type(item.lastName);
      this.elements.organizerEmail().type(item.email);
    });
  }

  validateDisplayedCurrentTab(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.eventListSection().contains(item.eventName).should('be.visible');
      this.elements.eventListSection().contains(item.eventName).parents('tr').find('[data-cy="group-block"]').should('contain', item.group);
      this.elements.eventListSection().contains(item.eventName).parents('tr').find('[data-cy="type-block"]').should('contain', item.type);
    });
  }

  validateDisplayedFinishedTab(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.eventListSection().contains(item.eventName).should('be.visible');
      this.elements.eventListSection().contains(item.eventName).parents('tr').find('[data-cy="group-block"]').should('contain', item.group);
      this.elements.eventListSection().contains(item.eventName).parents('tr').find('[data-cy="type-block"]').should('contain', item.type);
    });
  }

  validateDisplayContactInputField() {
    this.elements.organizerFirstName().should('be.visible');
    this.elements.organizerLastName().should('be.visible');
    this.elements.organizerEmail().should('be.visible');
  }
}

export const minisiteStep = new MinisiteStep();
