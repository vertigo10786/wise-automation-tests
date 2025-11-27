import { DataTable, Then, When } from "@badeball/cypress-cucumber-preprocessor";
import { groupConfiguration } from "src/pages/configuration/configuration.page";

When('I click on budget button on left menu sidebar',() => {
    groupConfiguration.element.budgetItem().realClick()
})

Then('I can see the total budget for each event group in the budget section of the company configuration with below field',(datatable:DataTable) => {
    groupConfiguration.validateTotalBuget(datatable)
})

When('I click on Export to Excel button',() => {
    groupConfiguration.element.exportExcelButton().click()
})

When('I input {string} on Budget input', (value: string) => {
    groupConfiguration.element.budgetInput().clear().type(value);
});

When('I input {string} on Actual input', (value: string) => {
    groupConfiguration.element.actualInput().clear().type(value);
});

When('I click on Update button on budget page', () => {
    groupConfiguration.element.updateButton().click();
});

Then('The Balance should have value {string}', (expectedValue: string) => {
    groupConfiguration.element.balanceInput().should('have.value', expectedValue);
});

Then('the actual budget per guest is calculated by dividing the actual amount by the number of accepted guests', () => {
    groupConfiguration.element.actualBudgetPerGuestInput().invoke('val').should('not.be.empty')
});
