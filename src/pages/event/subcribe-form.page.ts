import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from '../advaned-mini-wedsite/guest-companion.page';

class ScribeForm {
   element = {
      subscribeFormItem: () => cy.get('[data-cy="subscribe-form-item"]'),
      previewButton: () => cy.get('[data-cy="preview-button"]'),
      editSettingButton: () => cy.get('[data-cy="edit-setting-button"]'),
      subscribeFormSaveButton: () => cy.get('[data-cy="subscribe-form-save-button"]'),
      subscribeFormCancelButton: () => cy.get('[data-cy="subscribe-form-cancel-button"]'),
      minisitePreviewButton: () => cy.get('[data-cy="minisite-preview-button"]'),
      companionFormTab: () => cy.get('[data-cy="companion-form-tab"]'),
      guestFormTab: () => cy.get('[data-cy="guest-form-tab"]'),
      frSubmitText: () => cy.get('[data-cy="submit-text-fr"]'),
      enSubmitText: () => cy.get('[data-cy="submit-text-en"]'),
      deSubmitText: () => cy.get('[data-cy="submit-text-de"]'),
      minisiteItem: () => cy.get('[data-cy="minisite-item"]'),
      formTab: () => cy.get('[data-cy="form-tab"]'),
      layoutTab: () => cy.get('[data-cy="layout-tab"]'),
      alowModificationCheckbox: () => cy.get('input[name="allow_base_fields_modification"]'),
   };

   validateMinisiteInformation() {
      this.element.subscribeFormCancelButton().should('be.visible');
      this.element.subscribeFormSaveButton().should('be.visible');
      this.element.minisitePreviewButton().should('be.visible');
      this.element.layoutTab().should('be.visible');
      this.element.formTab().should('be.visible');
   }

   inputConfirmationButtonTextInput(dataTable: DataTable) {
      dataTable.hashes().forEach((item) => {
         this.element.frSubmitText().eq(0).clear().type(item.frText);
         this.element.enSubmitText().eq(0).clear().type(item.enText);
         this.element.deSubmitText().eq(0).clear().type(item.deText);
      });
   }

   inputCompanionInput(dataTable: DataTable) {
      dataTable.hashes().forEach((item) => {
         this.element.frSubmitText().eq(2).clear().type(item.frAdditionalSeat);
         this.element.enSubmitText().eq(2).clear().type(item.enAdditionalSeat);
         this.element.deSubmitText().eq(2).clear().type(item.deAdditionalSeat);
         this.element.frSubmitText().eq(4).clear().type(item.frSeatLabel);
         this.element.enSubmitText().eq(4).clear().type(item.enSeatLabel);
         this.element.deSubmitText().eq(4).clear().type(item.deSeatLabel)
         this.element.frSubmitText().eq(4).clear().type(item.frSeatLabel);
      });
   }

   dragRatingOption() {
      cy.get('div[data-sv-drop-target-ranking-item="0"]').last().as('target');
      cy.get('div[data-sv-drop-target-ranking-item="1"]').last().as('drop');
      cy.dragAndDrop(
        () => cy.get('@target'),
        () => cy.get('@drop').click()
      );
   }

   validateDisplayedExtendedField(dataTable: DataTable, email: string) {
       dataTable.hashes().forEach((item) => {
          guestCompanions.element
            .guestRow()
            .find('[data-cy="guest-standard-field-email"]')
            .contains(email)
            .parents('tr')
            .find('td[data-test^="guest-extended-field-form-question"]')
            .contains(item.extendedField)
            .scrollIntoView()
            .should('be.visible');
        });
   }

   validateDisplayedDelegateFiled(dataTable: DataTable, email: string) {
        dataTable.hashes().forEach((item) => {
          guestCompanions.element
            .guestRow()
            .find('[data-cy="guest-standard-field-email"]')
            .contains(email)
            .parents('tr')
            .find('td[class^="guest_delegating"]')
            .contains(item.extendedField)
            .scrollIntoView()
            .should('be.visible');
        });
   }

   validateDisplayedCompanionField(dataTable: DataTable, email: string) {
       dataTable.hashes().forEach((item) => {
          guestCompanions.element
            .companionRow()
            .find('[data-cy="guest-standard-field-email"]')
            .contains(email)
            .parents('tr')
            .find('td[data-test^="companion-extended-field-form-question"]')
            .contains(item.extendedField)
            .scrollIntoView()
            .should('be.visible');
        });
   }

   validateDisplayedSurveyField(dataTable: DataTable, email: string) {
       const expectedTitles = dataTable.raw().flat(); 
          guestCompanions.element
            .guestRow()
            .find('[data-cy="guest-standard-field-email"]')
            .contains(email)
            .parents('tr')
            .find('[data-cy="guest-survey-field"]')
            .each(($el) => {
               cy.wrap($el)
                 .invoke('attr', 'title')
                 .then((title) => {
                   if (title) {
                     expect(expectedTitles).to.include(title);
                   }
                 });
             });
   }

   validateDisplayedSurveyColumn(dataTable: DataTable) {
      dataTable.hashes().forEach((item) => {
         const field = item.extendedField.trim(); 
         cy.get(`[data-cy="${field}"]`).scrollIntoView();
         cy.get(`[data-cy="${field}"]`).should('exist');
       });
   }

   validateDispleyExtendedColumn(dataTable: DataTable) {
      dataTable.hashes().forEach((item) => {
         cy.get('th.sortable').first().scrollIntoView();
         cy.get('th.sortable').contains(item.extendedField).should('exist');
       });
   }

   typeOptionName(name: string) {
      cy.document().then((doc) => {
         const focused = doc.activeElement;
         cy.wrap(focused).type(`${name}{enter}`,{ force: true, delay: 50 });
       });
      }
}
export const scribeForm = new ScribeForm();
