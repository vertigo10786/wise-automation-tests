class NavbarFragment {
  elements = {
    accountBtn: () => cy.get('a[data-cy="account-btn"]'),
    logoutBtn: () => cy.get('a[data-cy="logout-btn"]'),
  };

  logout() {
    this.elements.accountBtn().click();
    this.elements.logoutBtn().click();
  }
}

export const navbar = new NavbarFragment();
