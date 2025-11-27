class WorkflowApproval {
   element = {
      workflowApprovalItem: () => cy.get('[data-cy="workflow-approval-item"]'),
      managerDropdown: () => cy.get('[data-cy="manage-dropdown"]'),
      showButton: () => cy.get('[data-cy="show-button"]'),
      pendingTable: () => cy.get('[data-cy="pending-table"]'),
      delegateFormTab: () => cy.get('[data-cy="delegate-form-tab"]'),
      delegateSubscriptionCheckbox: () => cy.get('[data-cy="delegate-subscription-checkbox"]'),
   };
}
export const workflowApproval = new WorkflowApproval();
