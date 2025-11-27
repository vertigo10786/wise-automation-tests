class GuestStep {
  element = {
    GuestBackButton: () => cy.get('[data-cy="guest-back-button"]'),
    numberPlaceInput: () => cy.get('[data-cy="number-place-input"]'),
    maxCompanioGuestInput: () => cy.get('[data-cy="max-companion-guest-input"]'),
    enableSupportCheckbox: () => cy.get('[data-cy="enable-support-checkbox"]'),
    allowModifyCheckbox: () => cy.get('[data-cy="allow-guest-modify-checkbox"]'),
    guestNextButton: () => cy.get('[data-cy="guest-next-step-button"]'),
    delegationCheckbox: () => cy.get('[data-cy="delegation-registration-checkbox"]'),
  };

  validateDisplayedRequiredField() {
    this.element.numberPlaceInput().should('be.visible');
    this.element.maxCompanioGuestInput().should('be.visible');
  }
}
export const guestStep = new GuestStep();
