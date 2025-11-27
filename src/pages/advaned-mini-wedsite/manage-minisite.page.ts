import { DataTable } from '@badeball/cypress-cucumber-preprocessor';

class ManageMinisite {
   elements = {
      advancedMiniWedsiteItem: () => cy.get('[data-cy="advanced-minisite-item"]'),
      createMinisiteButton: () => cy.get('[data-cy="create-minisite-button"]'),
      minisiteTitleInput: () => cy.get('[data-cy="minisite-title-input"]').find('input'),
      minisiteAccessUrlInput: () => cy.get('[data-cy="access-url-input"]'),
      uploadBackgroundFileInput: () => cy.get('#site_background_image'),
      titleFontDropdown: () => cy.get('[data-cy="title-font-dropdown"]').find('select'),
      menuBackgroundColorButton: () => cy.get('[data-cy="menu_background_color"] > div'),
      backbroundColorInput: () => cy.get('.sp-picker-container').eq(3).find('input'),
      uploadTopImageFileInput: () => cy.get('#site_top_image'),
      topImageAllignmentDropdown: () => cy.get('[data-cy="top-image-allign"]').find('select'),
      createButton: () => cy.get('[data-cy="create-button"]'),
      editPropertiesButton: () => cy.get('[data-cy="edit-properties-button"]'),
      templateButton: () => cy.get('#template-panel-button'),
      addTemplateNameInput: () => cy.get('[data-cy="template-name-input"]'),
      addTemplateButton: () => cy.get('[data-cy="add-template-button"]'),
      toastMessage: () => cy.get('.alert-unobsctructive-box'),
      tittleFontSizeInput: () => cy.get('[data-cy="title-font-size-input"]'),
      modalTemplateDropdown: () => cy.get('[data-cy="template-select"]'),
      modalUpdateButton: () => cy.get('[data-cy="modal-update-button"]'),
      templateSection: () => cy.get('[data-cy="template-section"]'),
      templateSaveButton: () => cy.get('[data-cy="template-save-button"]'),
      templateDropdown: () => cy.get('[data-cy="template-dropdown"]'),
      templateLoadButton: () => cy.get('[data-cy="template-load-button"]'),
      templateDeleteButton: () => cy.get('[data-cy="template-delete-button"]'),
      menuBackgroundColorInput: () => cy.get('[data-cy="menu_background_color"]').find('input'),
      updateExistTemplateButton: () => cy.get('[data-cy="update-existing-template-button"]'),
      addPageButton: () => cy.get('[data-cy="add-page-button"]'),
      languageDropdown: () => cy.get('[data-cy="language-dropdown"]'),
      pageSection: () => cy.get('[data-cy="page-section"]'),
      nameInput: () => cy.get('[data-cy="page-name-input"]').find('input'),
      pageTypeDropdown: () => cy.get('[data-cy="page-type-dropdow"]').find('select'),
      pageSaveButton: () => cy.get('[data-cy="page=save-button"]'),
      pageContent: () => cy.get('[data-cy="page-content"]').find('iframe'),
      successNote: () => cy.get('.alert-success'),
      topImagSizeInput: () => cy.get('[data-cy="top-image-size"]').find('input'),
      layoutTab: () => cy.get('[data-cy="layout-tab"]'),
   };

   validatePageContentValue(value: string) {
      this.elements.pageContent().then(function ($iframe) {
         const $body = $iframe.contents().find('body');
         cy.wrap($body[0]).invoke('text').should('eql', value);
      });
   }

   validateDisplayCreatedPage(name: string, type: string, language: string) {
      this.elements.pageSection().contains(name).should('be.visible');
      this.elements.pageSection().contains(name).parents('td').should('contain', type).and('contain', language);
   }

   inputPageContent(content: string) {
      this.elements.pageContent().then(function ($iframe) {
         const $body = $iframe.contents().find('body');
         cy.wrap($body[0]).clear().type(content);
      });
   }

   choosePageType(type: string) {
      switch (type) {
         case 'Subscribe form':
            this.elements.pageTypeDropdown().select(1, { force: true });
            break;
         case 'Survey':
            this.elements.pageTypeDropdown().select(2, { force: true });
            break;
         case 'Webex event':
            this.elements.pageTypeDropdown().select(3, { force: true });
            break;
         default:
            this.elements.pageTypeDropdown().select(0, { force: true });
      }
   }

   validateSpecificSnackbarMessage(message: string) {
      this.elements.toastMessage().should('be.visible').and('contain', message);
      this.elements.toastMessage().should('not.exist'); //wait for toast message to disappear
   }

   validateDisplayCreatedMinisite(dataTable: DataTable) {
      dataTable.hashes().forEach((item) => {
         cy.get('[data-cy="minisite-type"]').contains(item.type).should('be.visible');
         cy.get('[data-cy="minisite-address"]').contains(item.address).should('be.visible');
         cy.get('[data-cy="minisite-number-page"]').contains(item.pageNumber).should('be.visible');
         cy.get('[data-cy="minisite-language"]').contains(item.language).should('be.visible');
      });
   }

   selectTitleFont(font: string) {
      switch (font) {
         case 'Arial':
            this.elements.titleFontDropdown().select(4, { force: true });
            break;
         case 'Serif':
            this.elements.titleFontDropdown().select(1, { force: true });
            break;
         default:
            this.elements.titleFontDropdown().select(0, { force: true });
      }
   }

   chooseBackgroundColor(color: string) {
      this.elements.menuBackgroundColorButton().click();
      this.elements.backbroundColorInput().clear().type(`${color}{enter}`);
      cy.get('body').click(); // Close background color dropdown //
   }

   selectTopAllignment(option: string) {
      switch (option) {
         case 'Left':
            this.elements.topImageAllignmentDropdown().select(0, { force: true });
            break;
         default:
            this.elements.topImageAllignmentDropdown().select(2);
      }
   }
}
export const manageMinisite = new ManageMinisite();
