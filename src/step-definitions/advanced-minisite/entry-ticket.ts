import { Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { entryTicket } from 'src/pages/advaned-mini-wedsite/entry-ticket.page';

When('I click on the Entry Ticket item on left sidebar menu', () => {
  entryTicket.elements.entryTicketItem().click();
});

When('I upload image file {string} by clicking on the choose file button on image upper left side section', (filePath: string) => {
  entryTicket.elements.image1UploadButton().selectFile(filePath, { force: true });
});

When('I upload image file {string} by clicking on the choose file button on image bottom part section', (filePath: string) => {
  entryTicket.elements.image2UploadButton().selectFile(filePath, { force: true });
});

When('I click on Update ticket button', () => {
  entryTicket.elements.updateTicketButton().click();
});

Then('I should see imported image is displayed on image 1 field and image 2 field', () => {
  entryTicket.validateDisplayedUploadImage();
});

When('I click on delete button on image 1 upper left side field', () => {
  entryTicket.elements.deleteImage1Button().click();
});

When('I click on delete button on image 1 bottom part field', () => {
  entryTicket.elements.deleteImage2Button().click();
});

When('I click on Download Ticket button', () => {
  cy.clickElement('[data-cy="download-ticket-button"]');
});

Then('I should see downloaded file with name {string} is downloaded', (name: string) => {
  cy.wait(3000);
  cy.verifyDownload(name);
});
