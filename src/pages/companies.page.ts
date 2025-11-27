import { DataTable } from '@badeball/cypress-cucumber-preprocessor';
import dayjs from 'dayjs';
const day = dayjs().format('MMM-DD');
class CompaniesPage {
  elements = {
    companyDetail: () => cy.get('[data-cy="company-detail-field"]'),
    companiesTable: () => cy.get('.company-table'),
    companyNameInput: () => cy.get('[data-cy="companyname-input"]'),
    firstnNameInput: () => cy.get('[data-cy="firstname-input"]'),
    lastNameInput: () => cy.get('[data-cy="lastname-input"]'),
    phoneInput: () => cy.get('[data-cy="phone-input"]'),
    emailInput: () => cy.get('[data-cy="email-input"]'),
    updateButton: () => cy.get('[data-cy="create-company-button"]'),
    accountMenuButton: () => cy.get('[data-cy="account-btn"]'),
    logoutButton: () => cy.get('[data-cy="logout-btn"]'),
    checkInButton: () => cy.get('[data-cy="checkin-item"]'),
    companiesItem: () => cy.get('[data-cy="company-item"]'),
    addCompanyButton: () => cy.get('[data-cy="add-company-button"]'),
    limitEventInput: () => cy.get('[data-cy="limit-number-of-events-input"]'),
    limitReachedModal: () => cy.get('[data-cy="reached-limit-event-modal"]'),
    enable2faInput: () => cy.get('input#enable_2fa_1'),
    disable2faInput: () => cy.get('input#enable_2fa_0'),
    declineButton: () => cy.get('[data-cy="decline-button"]'),
    companyLogItem: () => cy.get('[data-cy="logs"]'),
    importLogButton: () => cy.get('[data-cy="import-logs-button"]'),
    eventLogButton: () => cy.get('[data-cy="event-logs-button"]'),
    settingLogButton: () => cy.get('[data-cy="setting-logs-button"]'),
    groupsLogButotn: () => cy.get('[data-cy="group-logs-button"]'),
    userLogButton: () => cy.get('[data-cy="user-logs-button"]'),
    logItem: () => cy.get('[data-cy="log-item"]'),
    statisticsButton: () => cy.get('li[role="presentation"]').eq(1),
    eventStatistics: () => cy.get('[data-cy="event-statistics"]'),
    guestStatistics: () => cy.get('[data-cy="guests-statistics"]'),
    groupStatistics: () => cy.get('[data-cy="groups-statistics"]'),
    exportXLSButton: () => cy.get('[data-cy="export-statistics-button"]'),
  };

  clickConfirmButton() {
    cy.on('window:confirm', cy.stub().returns(true));
  }

  validateDisplayLogCategories() {
    this.elements.userLogButton().should('be.visible');
    this.elements.groupsLogButotn().should('be.visible');
    this.elements.settingLogButton().should('be.visible');
    this.elements.eventLogButton().should('be.visible');
    this.elements.importLogButton().should('be.visible');
  }

  inputCompanyInformtion(dataTable: DataTable) {
    dataTable.hashes().forEach((item) => {
      this.elements.companyNameInput().clear().type(`${item.companyName}${day}`);
      this.elements.firstnNameInput().clear().type(item.firstName);
      this.elements.lastNameInput().clear().type(item.lastName);
      this.elements.phoneInput().clear().type(item.Phone);
      this.elements.emailInput().clear().type(item.EmailAdress);
    });
  }

  validateEditCompany(name: string, changeName: string) {
    this.elements.companiesTable().contains(`${name}${day}`).should('not.exist');
    this.elements.companiesTable().contains(`${changeName}${day}`).should('exist');
  }

  validateShowCompanyDetail(dataTable: DataTable) {
    dataTable.hashes().forEach((items) => {
      for (var dataName in items) {
        this.elements.companyDetail().contains(items[dataName]).scrollIntoView().should('be.visible');
      }
    });
  }

  navigatePage(url: string) {
    cy.url().should('contain', url);
  }

  clickAccountMenuButton(): void {
    this.elements.accountMenuButton().find('span').should('have.class', 'caret');
    this.elements.accountMenuButton().realClick().wait(1000);
  }

  clickLogoutButton(): void {
    this.elements.logoutButton().click({ force: true });
  }

  checkPageNavigation(pathname: string): void {
    cy.url().should('include', pathname);
  }

  validateStatisticsDisplay() {
    this.elements.eventStatistics().should('be.visible');
    this.elements.guestStatistics().should('be.visible');
    this.elements.groupStatistics().should('be.visible');
  }

  validateReportDownload() {
    cy.readFile('cypress/downloads/statistics.xlsx').should('exist');
  }
}
export const companiesPage = new CompaniesPage();
