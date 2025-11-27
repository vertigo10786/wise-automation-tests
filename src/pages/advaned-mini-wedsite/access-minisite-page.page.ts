import { DataTable } from '@badeball/cypress-cucumber-preprocessor';

class AccesMinisite {
  element = {
    minisiteTab: () => cy.get('[data-cy="minisite-tab"]'),
    pageLanguageButton: () => cy.get('[data-cy="minisite-language-dropdown-button"]'),
    languageDropdown: () => cy.get('[data-cy="language-dropdown-menu"]'),
    subcribeFormButton: () => cy.get('[data-cy="subscribe-form-button"]'),
    plusButton: () => cy.get('[data-cy="companion-plus-button"]'),
    companionTitle: () => cy.get('[data-cy="companion-header"]'),
    firstCompanionLabe: () => cy.get('[data-cy="company-label-block-0"]'),
    companionLabel: () => cy.get('[data-cy="company-label-block-1"]'),
    thirdCompanionLabel: () => cy.get('[data-cy="company-label-block-2"]'),
    attendanceDropdown: () => cy.get('[data-cy="type-attendance-dropdown"]'),
  };

  visitHybridMinisite() {
    cy.visit('https://onsite-event01.test.eventdemo.ch/en');
  }

  visitOnsiteMinisite() {
    cy.visit('https://managerminisite2.test.eventdemo.ch/en');
  }

  visitMemberMinisite() {
    cy.visit('https://memberminisite2.test.eventdemo.ch/en');
  }

  validateDisplayedPage(content: string, subsribeForm: string, survey: string) {
    this.element.minisiteTab().contains(content).should('be.visible');
    this.element.minisiteTab().contains(subsribeForm).should('be.visible');
    this.element.minisiteTab().contains(survey).should('be.visible');
  }

  clickAndChooseLanguageOpton(option: string) {
    this.element.pageLanguageButton().click();
    this.element.languageDropdown().contains(option).realClick();
  }

  inputFirstCompanionField(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      cy.get('#sq_108i').type(item.firstName);
      cy.get('#sq_109i').type(item.lastName);
      cy.get('#sq_111i').type(item.email);
      cy.get('#sq_112i').should('not.be.disabled').click().type(`${item.company}{enter}`);
    });
  }

  inputSecondCompanionField(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      cy.get('#sq_113i').type(item.firstName);
      cy.get('#sq_114i').type(item.lastName);
      cy.get('#sq_116i').type(item.email);
      cy.get('#sq_117i').should('not.be.disabled').click().type(`${item.company}{enter}`);
    });
  }

  inputThirdCompanionField(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      cy.get('#sq_118i').type(item.firstName);
      cy.get('#sq_119i').type(item.lastName);
      cy.get('#sq_121i').type(item.email);
      cy.get('#sq_122i').should('not.be.disabled').click().type(`${item.company}{enter}`);
    });
  }
}
export const accessMinisite = new AccesMinisite();
