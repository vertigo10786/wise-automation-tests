import dayjs from 'dayjs';
import { scribeForm } from './subcribe-form.page';
class GuestSurvey {
  element = {
    surveyItem: () => cy.get('[data-cy="survey-item"]'),
    surveyPreviewButton: () => cy.get('[data-cy="survey-preview-button"]'),
    simplePreviewButton: () => cy.get('[data-cy="simple-preview-button"]'),
    surveySaveButton: () => cy.get('[data-cy="survey-save-button"]'),
    svcLibrary: () => cy.get('.svc-page__content'),
    response1Input: () => cy.get('#sq_100i_0'),
    surveyValidateButton: () => cy.get('[data-cy="survey-validate-button"]'),
    surveyAnswerTab: () => cy.get('[data-cy="survey-answer-tab"]'),
    surveyChart: () => cy.get('.chartjs-size-monitor'),
    chartDownloadButton: () => cy.get('[data-cy="survey-xls-download-button"]'),
    languageDropdown: () => cy.get('.dropdown-menu'),
    radioField: () => cy.get('.svc-question__content--radiogroup'),
    radioButton: () => cy.get('.svc-toolbox__item--icon-radiogroup'),
    dropdownButton: () => cy.get('.svc-toolbox__item--icon-dropdown'),
    checkboxButton: () => cy.get('.svc-toolbox__item--icon-checkbox'),
    ratingButton: () => cy.get('.svc-toolbox__item--icon-rating'),
    rankingButton: () => cy.get('.svc-toolbox__item--icon-ranking'),
    tagboxButton: () => cy.get('.svc-toolbox__item--icon-tagbox'),
    booleanButton: () => cy.get('.svc-toolbox__item--icon-boolean'),
    matrixButton: () => cy.get('.svc-toolbox__item--icon-matrix'),
    singleTextButton: () => cy.get('.svc-toolbox__item--icon-text'),
    checkboxInput: () => cy.get('#sq_104i_0'),
    dropdownDroppdown: () => cy.get('#sq_101i_0'),
    dropdownOption: () => cy.get('div.sv-list__item-body'),
    tagboxDropdown: () => cy.get('#sq_105i_0'),
    tagboxOption: () => cy.get('ul#sq_105i_list').find('li'),
    booleanToggle: () => cy.get('div.sv-boolean__switch'),
    singleTextInput: () => cy.get('#sq_108i'),
    ratingField: () => cy.get('#sq_102'),
    chartHeader: () => cy.get('div.panel-heading'),
    firstRowMatrixOption: () => cy.get('input[name="sq_107_Row_1"]'),
    secondRowMatrixOption: () => cy.get('input[name="sq_107_Row_2"]'),
    longTextButton: () => cy.get('.svc-toolbox__item--icon-comment'),
    rangkingOption1: () => cy.get('div[data-sv-drop-target-ranking-item="2"]'),
    rangkingOption2: () => cy.get('div[data-sv-drop-target-ranking-item="0"]'),
    surveyField: () => cy.get('.svc-question__content'),
    surveyDeleteButton: () => cy.get('.svc-question__content-actions').first().find('button.sv-action-bar-item').eq(4),
    completingMassage: () => cy.get('div.sv_completed_page'),
  };

  deleteRadioField() {
    this.element.surveyField().first().should('be.visible');
    this.element.surveyField().first().click();
    this.element.surveyDeleteButton().click().wait(1000);
    this.element.surveyDeleteButton().click();
  }

  clickRadioOption() {
    this.element.response1Input().should('be.visible').click();
  }

  validateDownloadFile(fileName: string) {
    const today = dayjs().format('YYYY-MM-DD');
    cy.verifyDownload(`${fileName}-${today}.Xlsx`);
  }

  validateExportUser(fileName: string) {
    const today = dayjs().format('YYYYMMDD');
    cy.verifyDownload(`${fileName}_${today}.csv`);
  }

  chooseDropdownType(header: string) {
    this.element.dropdownButton().scrollIntoView().should('be.visible');
    this.element.dropdownButton().click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  chooseCheckboxType(header: string) {
    this.element.checkboxButton().scrollIntoView().should('be.visible').click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  chooseRatingType(header: string) {
    this.element.ratingButton().scrollIntoView().should('be.visible').click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  chooseRankingType(header: string) {
    this.element.rankingButton().scrollIntoView().should('be.visible').click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  chooseTagboxType(header: string) {
    this.element.tagboxButton().scrollIntoView().should('be.visible').click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  chooseBooleanType(header: string) {
    this.element.booleanButton().scrollIntoView().should('be.visible').click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  chooseMatrixType(header: string) {
    this.element.matrixButton().scrollIntoView().should('be.visible').click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  chooseSingleTextType(header: string) {
    this.element.singleTextButton().scrollIntoView().should('be.visible').click({force:true}).wait(1000)
    scribeForm.typeOptionName(header);
  }

  clickMatrixOption() {
    this.element.firstRowMatrixOption().first().click();
    this.element.secondRowMatrixOption().eq(1).click();
  }

  validateDisplayedPieChart(radio, checkbox, boolean):void {
    this.element.chartHeader().contains(radio).parents('.survey-answer-panel').find('[data-cy="radiogroup"]').should('be.visible');
    this.element.chartHeader().contains(checkbox).scrollIntoView().parents('.survey-answer-panel').find('[data-cy="dropdown"]').should('be.visible');
    this.element.chartHeader().contains(boolean).scrollIntoView().parents('.survey-answer-panel').find('[data-cy="boolean"]').should('be.visible');
  }

  validateDisplayedVerticalBarChart(tagbox, matrix) {
    this.element.chartHeader().contains(tagbox).scrollIntoView().parents('.survey-answer-panel').find('[data-cy="tagbox"]').should('be.visible');
    this.element.chartHeader().contains(matrix).scrollIntoView().parents('.survey-answer-panel').find('[data-cy="matrix"]').should('be.visible');
  }

  dragRankingOption() {
    this.element.rangkingOption1().as('target');
    this.element.rangkingOption2().as('drop');
    cy.dragAndDrop(
      () => cy.get('@target'),
      () => cy.get('@drop').click()
    );
  }
}
export const guestSurvey = new GuestSurvey();
