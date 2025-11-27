class EntryTicket {
   elements = {
      entryTicketItem: () => cy.get('[data-cy="entry-ticket-item"]'),
      image1UploadButton: () => cy.get('[data-cy="image1-upload"]').find('input[type="file"]'),
      image2UploadButton: () => cy.get('[data-cy="image2-upload"]').find('input[type="file"]'),
      updateTicketButton: () => cy.get('[data-cy="ticket-update-button"]'),
      deleteImage1Button: () => cy.get('[data-cy="image-field"]').find('button'),
      deleteImage2Button: () => cy.get('[data-cy="image2-field"]').find('button'),
      image1Field: () => cy.get('[data-cy="image-field"]').find('img'),
      image2Field: () => cy.get('[data-cy="image2-field"]').find('img'),
   };

   validateDisplayedUploadImage() {
      this.elements.image1Field().should('be.visible');
      this.elements.image2Field().should('be.visible');
   }
}
export const entryTicket = new EntryTicket();
