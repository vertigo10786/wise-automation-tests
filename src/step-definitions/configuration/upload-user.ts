import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { adminPage } from 'src/pages/Admin/admin.page';

When('I click on the Upload a XLS file button', () => {
  adminPage.elements.uploadFileButton().click();
});

When('I upload people file {string} by clicking on the Open button', (filePath: string) => {
  adminPage.elements.uploadFileInput().selectFile(filePath, { force: true });
});

Then('I should see a import user list is displayed with following information', (dataTable: DataTable) => {
  adminPage.validateImportList(dataTable);
});

When('I click on Confirm the importation button to confirm upload file', () => {
  adminPage.elements.confirmUploadButton().scrollIntoView().click();
});

Then('I should see {string} note and list user imported is displayed', (note: string, dataTable: DataTable) => {
  adminPage.validateSuccessUpload(note, dataTable);
});
