import { DataTable } from "@badeball/cypress-cucumber-preprocessor";

class GroupConfiguration {
   element = {
      groupItem: () => cy.get('[data-cy="group-item"]'),
      createNewGroupButton: () => cy.get('[data-cy="create-new-group-button"]'),
      createGroupButton: () => cy.get('[data-cy="create-group-button"]'),
      groupNameBlock: () => cy.get('[data-cy="group-name-block"]'),
      groupNameInput: () => cy.get('[data-cy="name-input"]'),
      groupDescriptionInput: () => cy.get('[data-cy="description-input"]'),
      groupUserButton: () => cy.get('[data-cy="group-user-button"]'),
      addUserButton: () => cy.get('[data-cy="add-user-button"]'),
      userEmailBlock: () => cy.get('[data-cy="user-email-block"]'),
      assignButton: () => cy.get('[data-cy="assign-button"]'),
      emailUserSearchInput: () => cy.get('[data-cy="email-user-field-search"]'),
      selectAllCheckbox: () => cy.get('[data-cy="select-all-checkbox"]'),
      budgetItem:() => cy.get('[data-cy="budget-item"]'),
      buddgetGroup:() => cy.get('#budget-group'),
      exportExcelButton:() => cy.get('.export-btn'),
      annualBudgetInput:() =>  cy.get('[data-cy="annual-budget-input"]'),
      userItem:() =>  cy.get('[data-cy="user-item"]'),
      notAllowMessage:() => cy.get('div.container-full'),
      roleUserDropdown:() =>  cy.get('[data-cy="role-user-dropdown"]'),
      budgetInput:() => cy.get('[data-cy="budget-input"]'),
      actualInput:() => cy.get('[data-cy="actual-input"]'),
      updateButton:() => cy.get('[data-cy="budget-update-button"]'),
      balanceInput:() => cy.get('[data-cy="balance-input"]'),
      actualBudgetPerGuestInput:() => cy.get('[data-cy="actual-per-guest-input"]'),

   };

   ValidateDisplayedRoleList(dataTable:DataTable) {
      dataTable.hashes().forEach(item => {
         this.element.roleUserDropdown().find('option').should('contain',item.role)
     })
   }

   validateTotalBuget(dataTable:DataTable) {
     dataTable.hashes().forEach(item => {
         this.element.buddgetGroup().find('th').contains(item.budgetSection).should('be.visible')
      })
   }

   inputGroupInput(dataTable:DataTable){
      dataTable.hashes().forEach((item) => {
         groupConfiguration.element.groupNameInput().clear().type(item.name);
         groupConfiguration.element.groupDescriptionInput().clear().type(item.description);
         if (item.budget !== undefined && item.budget !== null) {
            if (item.budget.trim() === '') {
               this.element.annualBudgetInput().clear();
            } else {
               this.element.annualBudgetInput().type(item.budget);
            }
          }
      });
   }
   
   validateNewGroupCreated(dataTable:DataTable){
      dataTable.hashes().forEach((item) => {
         this.element.groupNameBlock().contains(item.name).should('exist')
         this.element.groupNameBlock().parent().find('td').contains(item.description).should('be.visible');
         this.element.groupNameBlock().parent().find('td').contains(item.setAnnualBudget).should('be.visible');
      })
   }

   checkEmailCheckbox(dataTable:DataTable){
      dataTable.hashes().forEach((item) => {
         this.element.userEmailBlock().contains(item.email).parent().find('[data-cy="check-checkbox"]').check();
      });
   }

   validateDisplayedAssignUser(dataTable:DataTable){
      dataTable.hashes().forEach((item) => {
         groupConfiguration.element.userEmailBlock().should('contain', item.userEmail);
      });
   }

   
}
export const groupConfiguration = new GroupConfiguration();
