import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { scribeForm } from 'src/pages/event/subcribe-form.page';
import { guestSurvey } from 'src/pages/event/survey.page';

When('I click on survey item on left sidebar menu', () => {
  guestSurvey.element.surveyItem().click();
});

When('I click on Preview button', () => {
  guestSurvey.element.surveyPreviewButton().invoke('removeAttr', 'target').click();
});

When('I click on preview button on simple minisite', () => {
  guestSurvey.element.simplePreviewButton().invoke('removeAttr', 'target').click();
});

Then('The Validate Button on survey form is not exist', () => {
  guestSurvey.element.surveyValidateButton().should('not.exist');
});

When('I click on Save button on survey form', () => {
  guestSurvey.element.svcLibrary().find('span.svc-string-editor__content').should('be.visible');
  guestSurvey.element.surveySaveButton().click();
});

When('I click on option 1 input of Radio field', () => {
  guestSurvey.clickRadioOption();
});

When('I click on Validate Button on survey form', () => {
  guestSurvey.element.surveyValidateButton().click();
});

When('I click on survey answer tab', () => {
  guestSurvey.element.surveyAnswerTab().click();
});

Then('I should see survey chart is displayed', () => {
  guestSurvey.element.surveyChart().should('exist');
});

Then('I should see the chart download button not exist', () => {
  guestSurvey.element.chartDownloadButton().should('not.exist');
});

When('I click on chart download button', () => {
  guestSurvey.element.chartDownloadButton().click();
});

When('I choose {string} on language dropdown on survey page', (option: string) => {
  guestSurvey.element.languageDropdown().contains(option).click();
});

Then('The downloaded file with name {string} is downloaded successful', (fileName: string) => {
  guestSurvey.validateDownloadFile(fileName);
});

Then('The export user file with name {string} is downloaded successful', (fileName: string) => {
  guestSurvey.validateExportUser(fileName);
});

When('I change Radio question name to {string}', (header: string) => {
  guestSurvey.element.radioField().find('span.svc-string-editor').first().type(`${header}{enter}`);
});

When('I click on delete button where question 1 field and question 2 field', () => {
  guestSurvey.deleteRadioField();
});

When('I click on Radio Button and type {string} on radio label input on survey section', (header: string) => {
  guestSurvey.element.radioButton().scrollIntoView().should('be.visible').click({force:true}).wait(500)
  scribeForm.typeOptionName(header);
});

When('I click on Dropdown Button and type {string} on dropdown label input on survey section', (header: string) => {
  guestSurvey.chooseDropdownType(header);
});

When('I click on Checkbox Button and type {string} on checkbox label input on survey section', (header: string) => {
  guestSurvey.chooseCheckboxType(header);
});

When('I click on Rating Button and type {string} on rating label input on survey section', (header: string) => {
  guestSurvey.chooseRatingType(header);
});

When('I click on Ranking Button and type {string} on ranking label input on survey section', (header: string) => {
  guestSurvey.chooseRankingType(header);
});

When('I click on tagbox Button and type {string} on tagbox label input on survey section', (header: string) => {
  guestSurvey.chooseTagboxType(header);
});

When('I click on boolean Button and type {string} on boolean label input on survey section', (header: string) => {
  guestSurvey.chooseBooleanType(header);
});

When('I click on matrix Button and type {string} on matrix label input on survey section', (header: string) => {
  guestSurvey.chooseMatrixType(header);
});

When('I click on single text Button and type {string} on single text labet input on survey section', (header: string) => {
  guestSurvey.chooseSingleTextType(header);
});

When('I click on {string} option on Rating field on Survey Form', (option: string) => {
  guestSurvey.element.ratingField().find('div[role="presentation"]').contains(option).click();
});

When('I click on Checkbox Button and type {string} on header input', (header: string) => {
  guestSurvey.element.checkboxButton().scrollIntoView().realClick().type(header);
});

When('I click on long text button and type {string} on header input', (header: string) => {
  guestSurvey.element.longTextButton().scrollIntoView().realClick().type(header);
});

When('I click on single text Button and type {string} on header input', (name: string) => {
  guestSurvey.element.singleTextButton().click({ force: true }).type(name, { force: true });
});

When('I drag item 2 option to item1 option', () => {
  guestSurvey.dragRankingOption();
});

Then('I should see {string} field, {string} field, {string} field will display a pie chart', (radio: string, checkbox: string, boolean: string) => {
  guestSurvey.validateDisplayedPieChart(radio, checkbox, boolean);
});

Then('The {string} field display a star rating view', (rating: string) => {
  guestSurvey.element.chartHeader().contains(rating).scrollIntoView().parents('.survey-answer-panel').find('[data-cy="rating"]').should('be.visible');
});

Then('The {string} field and {string} field should have a horizonal bar chart', (checkbox: string, ranking: string) => {
  guestSurvey.element.chartHeader().contains(checkbox).scrollIntoView().parents('.survey-answer-panel').find('[data-cy="checkbox"]').should('be.visible');
  guestSurvey.element.chartHeader().contains(ranking).scrollIntoView().parents('.survey-answer-panel').find('[data-cy="ranking"]').should('be.visible');
});

Then('The {string} field, {string} field show have a vertical bar chart', (tagbox: string, matrix: string) => {
  guestSurvey.validateDisplayedVerticalBarChart(tagbox, matrix);
});

Then('The completing message ís displayed', () => {
  guestSurvey.element.completingMassage().should('be.visible');
});

Then('The Validate Button is not exist on survey page', () => {
  guestSurvey.element.surveyValidateButton().should('not.exist');
});
