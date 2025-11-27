declare namespace Cypress {
  interface Chainable<Subject = any> {
    dragAndDrop(subjectSelector: () => Cypress.Chainable<JQuery<HTMLElement>>, targetSelector: () => Cypress.Chainable<JQuery<HTMLElement>>): typeof dragAndDrop;
    selectItemInDropdown(keyword: string, itemInfoLocator: string): Chainable<JQuery<HTMLElement>>;
    clickElement(itemInfoLocator: string): Chainable<JQuery<HTMLElement>>;
  }
}

const dragAndDrop = (subjectSelector: () => Cypress.Chainable<JQuery<HTMLElement>>, targetSelector: () => Cypress.Chainable<JQuery<HTMLElement>>): void => {
  subjectSelector().realMouseDown({ button: 'left', position: 'center' }).realMouseMove(0, 10, { position: 'center' });
  targetSelector().realMouseMove(0, 0, { position: 'center' }).realMouseUp();
};

Cypress.Commands.add('dragAndDrop', dragAndDrop);

Cypress.Commands.add('selectItemInDropdown', (keyword: string, itemInfoLocator: string) => {
  return cy.get(itemInfoLocator).each((el) => {
    expect(Cypress.dom.isDetached(el)).equal(false);
    if (el.text().includes(keyword)) {
      cy.wrap(el).select(keyword);
    }
  });
});

Cypress.Commands.add('clickElement', (elementLocator: string) => {
  cy.get(elementLocator).scrollIntoView().should('be.visible').click();
});
