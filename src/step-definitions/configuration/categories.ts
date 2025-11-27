import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { adminPage } from 'src/pages/Admin/admin.page';

When('I click on Configarution button on the right menu', () => {
   adminPage.elements.configurationButton().click({force:true});
});

When('I click on categories button on left menu sidebar', () => {
   adminPage.elements.categoriesButton().first().click();
});

When('I click on Create a new category button on Categories section', () => {
   adminPage.elements.createCatogoriesButton().click();
});

When('I input on category form with following field', (dataTable: DataTable) => {
   adminPage.inputCategoryInformation(dataTable);
});

When('I click on create a new category button on create category form', () => {
   adminPage.elements.createUpdateButton().last().click();
});

Then('I should see a category name {string} is created on categories Table', (categoriesName: string) => {
   adminPage.elements.userSection().contains(categoriesName).should('be.visible');
});

When('I click on Edit Button where category name {string}', (categoryName: string) => {
   adminPage.elements.userSection().contains(categoryName).parent().find('a[title="Edit"]').click();
});

When('I click on Update button on Edit Category form', () => {
   adminPage.elements.createUpdateButton().last().click();
});

Then('I should see category name {string} is changed to {string}', (categoryName: string, changedName: string) => {
   adminPage.validateEditCategories(categoryName, changedName);
});

When('I click on Delete Button where category name {string}', (categoryName: string) => {
   adminPage.elements.userSection().contains(categoryName).parent().find('[data-cy="delete-button"]').click();
});

Then('I should see category name {string} is deleted from categories table', (categoryName: string) => {
   adminPage.elements.userSection().contains(categoryName).should('not.exist');
});

When('I click on Eventwise Logo', () => {
   cy.clickElement('a.navbar-left')
})