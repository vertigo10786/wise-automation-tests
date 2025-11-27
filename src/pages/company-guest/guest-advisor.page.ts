import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import { guestCompanions } from '../advaned-mini-wedsite/guest-companion.page';
import { minisiteStep } from '../event/minisite-step';

class GuestAdvisor {
  element = {
    guestAdvisorDropdown: () => cy.get('[data-cy="guest_advisor-dropdown"]'),
    guestAdvisorEmailBlock: () => cy.get('[data-cy="guest_advisor-email-block"]'),
    advisorSaveButton: () => cy.get('[data-cy="select_guest_advisor-save-button"]'),
  };

  validateAdvisorLinkGuest(advisorEmail: string, guestEmail: string) {
    guestCompanions.element
      .guestRow()
      .find('[data-cy="email-block"]')
      .contains(guestEmail)
      .parent()
      .find('[data-cy="advisor-email-block"]')
      .find('span')
      .should('have.attr', 'title')
      .then((title) => {
        expect(title).to.equal(advisorEmail);
      });
  }

  validateAdvisorViewEventList(eventName: string) {
    minisiteStep.elements
      .eventListSection()
      .contains(new RegExp('^' + eventName + '$'))
      .parents('tr')
      .find('[data-cy="event-open-button"]')
      .should('exist');
    minisiteStep.elements
      .eventListSection()
      .contains(new RegExp('^' + eventName + '$'))
      .parents('tr')
      .find('[data-cy="event-edit-button"]')
      .should('not.exist');
    minisiteStep.elements
      .eventListSection()
      .contains(new RegExp('^' + eventName + '$'))
      .parents('tr')
      .find('[data-cy="event-delete-button"]')
      .should('not.exist');
    minisiteStep.elements
      .eventListSection()
      .contains(new RegExp('^' + eventName + '$'))
      .parents('tr')
      .find('[data-cy="event-duplicate-button"]')
      .should('not.exist');
  }

  validateImportedGuestLinkToAdvisor(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      guestCompanions.element.guestRow().find('[data-cy="email-block"]').contains(item.emailAddress).parent().find('[data-cy="advisor-email-block"]').should('contain', item.advisorEmail);
    });
  }
}
export const guestAdvisor = new GuestAdvisor();
