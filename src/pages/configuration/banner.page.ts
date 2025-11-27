import dayjs from 'dayjs';

class Banner {
  element = {
    bannerField: () => cy.get('[data-cy="banner-field"]'),
    startDateInput: () => cy.get('[data-cy="start-date-field"]').find('input.form-control').eq(0),
    endDateInput: () => cy.get('[data-cy="end-date-field"]').find('input.form-control').eq(0),
    starTimeInput: () => cy.get('[data-cy="start-time"]').find('input'),
    endTimeInput: () => cy.get('[data-cy="end-time"]').find('input'),
    colorField: () => cy.get('ul[role="listbox"]'),
    dotElement: () => cy.get('div.vc-compact-dot'),
    englishMessageInput: () => cy.get('[data-cy="banner-message-en"]'),
    frenchMessageInput: () => cy.get('[data-cy="banner-message-fr"]'),
    germanMessageInput: () => cy.get('[data-cy="banner-message-de"]'),
    itatianMessageInput: () => cy.get('[data-cy="banner-message-it"]'),
    bannerStartDateInput:() => cy.get('input[dusk="banner-start-date"]'),
    bannerEndDateInput:() => cy.get('input[dusk="banner-end-date"]'),
  };

  verifyOptionalField() {
    this.element.startDateInput().should('be.visible');
    this.element.endDateInput().should('be.visible');
    this.element.starTimeInput().should('be.visible');
    this.element.endTimeInput().should('be.visible');
  }

  verifyDefaultColor() {
    this.element
      .colorField()
      .first()
      .find('li')
      .filter('[style="background: rgb(0, 156, 224);"]')
      .within(() => {
        this.element.dotElement().should('exist');
      });
    this.element
      .colorField()
      .last()
      .find('li')
      .filter('[style="background: rgb(255, 255, 255);"]')
      .within(() => {
        this.element.dotElement().should('exist');
      });
  }

  inputStartDate(startDate: string) {
    const date = dayjs().add(parseInt(startDate), 'day').format('DD/MM/YYYY');
    this.element.startDateInput().clear().type(date);
    cy.get('body').click(1000, 1000);
  }

  inputEndDate(endDate: string) {
    const date = dayjs().add(parseInt(endDate), 'day').format('DD/MM/YYYY');
    this.element.endDateInput().clear().type(date, { force: true });
    cy.get('body').click(100, 1000);
  }

  inputBannerStartDate(startDate: string) {
    const date = dayjs().add(parseInt(startDate), 'day').format('DD/MM/YYYY');
    this.element.bannerStartDateInput().clear().type(date);
    cy.get('body').click(1000, 1000);
  }

  inputBannerEndDate(endDate: string) {
    const date = dayjs().add(parseInt(endDate), 'day').format('DD/MM/YYYY');
    this.element.bannerEndDateInput().clear().type(date, { force: true });
    cy.get('body').click(100, 1000);
  }

  verifyDisplayErrorMessageTime(message: string) {
    cy.get('[data-cy="end-date-field"]').find('span.error').should('contain', message);
  }

  verifyDispplayStartDateErrroMassage(message: string) {
    cy.get('[data-cy="start-date-field"]').find('span.error').should('contain', message);
  }

  inputStartTimeInput(time: number) {
    this.element.starTimeInput().click();
    cy.get('[data-cy="start-time"]')
      .find('.drop-down')
      .within(() => {
        cy.get('.select-list').contains(+time).click();
      });
    cy.get('body').click(1000, 1000); // To hide start time Dropdown //
  }

  inputEndTimeInput(endTime: number) {
    this.element.endTimeInput().click();
    cy.get('[data-cy="end-time"]')
      .find('.drop-down')
      .within(() => {
        cy.get('.select-list').contains(+endTime).click();
      });
    cy.get('body').click(1000, 1000); // To hide start time Dropdown //
  }
}
export const banner = new Banner();
