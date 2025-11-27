import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from 'src/pages/advaned-mini-wedsite/guest-companion.page';
import { scribeForm } from 'src/pages/event/subcribe-form.page';

When('I click on Subcribe Form item on left menu sidebar', () => {
  scribeForm.element.subscribeFormItem().click();
});

When('I click on Edit Setting Button on subscribe form', () => {
  scribeForm.element.editSettingButton().click();
});

When('I input on the confirmation button text input with following information', (dataTable: DataTable) => {
  scribeForm.inputConfirmationButtonTextInput(dataTable);
});

When('I input on the Companion input fields with following information', (dataTable: DataTable) => {
  scribeForm.inputCompanionInput(dataTable);
});

When('I click on Companion Form Tab', () => {
  scribeForm.element.companionFormTab().scrollIntoView().click().wait(1000);
});

When('I click on Guest Form Tab', () => {
  scribeForm.element.guestFormTab().click().wait(1000);
});

Then('I should see Preview Button is visible', () => {
  scribeForm.element.previewButton().should('exist');
});

When('I click on Save Button on Subscribe Form page', () => {
  scribeForm.element.subscribeFormSaveButton().scrollIntoView().should('be.visible').should('not.be.disabled').wait(1500).dblclick();
});

When('I click on mini-site item on left sidebar menu', () => {
  scribeForm.element.minisiteItem().click();
});

When('The minisite displayed with form tab, layout tab, save button, cancel button, preview button', () => {});

When('I click on preview button', () => {
  scribeForm.element.minisitePreviewButton().invoke('removeAttr', 'blank').click();
});

When('I check on alow Modification of standard fields checkbox', () => {
  scribeForm.element.alowModificationCheckbox().check();
});

When('I input {string} on Message - Event fully booked input', (mesage: string) => {
  scribeForm.element.enSubmitText().eq(1).clear().type(mesage);
});

When('I drag item 2 option to item1 option on Companion Form', () => {
  scribeForm.dragRatingOption()
});

Then('I should see the new field displayed on Extended fields with below infomation', (dataTable: DataTable) => {
 scribeForm.validateDispleyExtendedColumn(dataTable);
});

Then('The Extended Field where guest email {string} is displayed with below information', (email: string, dataTable: DataTable) => {
  scribeForm.validateDisplayedExtendedField(dataTable,email);
});

Then('The Delegate form where guest email {string} is displayed with below information', (email: string, dataTable: DataTable) => {
  scribeForm.validateDisplayedDelegateFiled(dataTable,email);
});

Then('The Extended Field Companion where companion email {string} is displayed with below information', (email: string, dataTable: DataTable) => {
  scribeForm.validateDisplayedCompanionField(dataTable,email);
});

Then('The Survey Extended Field where email {string} is displayed with below information',(email:string,dataTable: DataTable) =>{
  scribeForm.validateDisplayedSurveyField(dataTable,email);
})

When('I type {string} on input option',(name:string) => {
  scribeForm.typeOptionName(name)
})

Then('I should see the new field displayed on Extended Survey fields with below infomation',(dataTable:DataTable) => {
  scribeForm.validateDisplayedSurveyColumn(dataTable);
})