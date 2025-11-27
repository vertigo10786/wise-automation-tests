class LoginPage {
  elements = {
    root: () => cy.get('#app'),
    username: () => cy.get('#email'),
    password: () => cy.get('#password'),
    submitBtn: () => cy.get('button[data-cy="btn-login"]'),
    authenticationDropdown: () => cy.get('.select-selected'),
  };

  visitDemoPage() {
    cy.visit('https://test.eventdemo.ch', { timeout: 90000 });
    cy.url().should('contain', '/');
  }

  login(username: string, password: string) {
    cy.wait(2000)
    this.elements.authenticationDropdown().should('be.visible');
    this.elements.username().should('be.visible').should('not.be.disabled').type(username,{force:true});
    this.elements.password().should('be.visible').should('not.be.disabled').type(password,{force:true});
    this.elements.submitBtn().should('be.visible').click({force:true});
  }

  loginWithAdminAccount(email: string) {
    cy.wait(2000)
    this.elements.authenticationDropdown().should('be.visible');
    this.elements.username().should('be.visible').should('not.be.disabled').type(email,{force:true});
    this.elements.password().should('be.visible').should('not.be.disabled').type(`${Cypress.env('adminPassword')}`,{force:true});
    this.elements.submitBtn().should('be.visible').click({force:true}); 
  }

  loginWithManagerAccount(email: string) {
    cy.wait(2000)
    this.elements.authenticationDropdown().should('be.visible');
    this.elements.username().should('be.visible').should('not.be.disabled').type(email,{force:true}); 
    this.elements.password().should('be.visible').should('not.be.disabled').type(`${Cypress.env('managerPassword')}`,{force:true});
    this.elements.submitBtn().should('be.visible').click({force:true});
  }

  loginWithMemberAccount(email: string) {
    cy.wait(2000)
    this.elements.authenticationDropdown().should('be.visible');
    this.elements.username().should('be.visible').should('not.be.disabled').type(email,{force:true});  
    this.elements.password().should('be.visible').should('not.be.disabled').type(`${Cypress.env('managerPassword')}`,{force:true});
    this.elements.submitBtn().should('be.visible').click({force:true});  
  }

  loginWithGuestAdvisorAccout(email: string) {
    cy.wait(2000)
    this.elements.authenticationDropdown().should('be.visible');
    this.elements.username().should('be.visible').should('not.be.disabled').type(email,{force:true});
    this.elements.password().should('be.visible').should('not.be.disabled').type(`${Cypress.env('guestAdvisorPassword')}`,{force:true});
    this.elements.submitBtn().should('be.visible').click({force:true});
  }

  loginWithNewPassword(email: string) {
    cy.wait(2000)
    this.elements.authenticationDropdown().should('be.visible');
    this.elements.username().should('be.visible').should('not.be.disabled').type(email,{force:true});
    this.elements.password().should('be.visible').should('not.be.disabled').type(`${Cypress.env('newPassword')}`,{force:true});
    this.elements.submitBtn().should('be.visible').click({force:true});
  }

  selectLanguageOnLoginPage(language: string) {
    cy.get('li.login-dropdown').last().realClick();
    cy.get('ul.login-dropdown-menu').find('li').contains(language).click({ force: true });
  }
}

export const loginPage = new LoginPage();
