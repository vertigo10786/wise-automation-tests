import { DataTable, Then, When } from "@badeball/cypress-cucumber-preprocessor"
import { groupConfiguration } from "src/pages/configuration/configuration.page"

When('I click on User Item on left menu Background',() => {
   groupConfiguration.element.userItem().click()
})

When('I click on Role dropdown where email {string}', (email:string) => {
    groupConfiguration.element.userEmailBlock().contains(email).parent().find('[data-cy="role-user-dropdown"]').parent().click()
})

Then('I should see a list role on role dropdown is displayed with below informartion',(dataTable:DataTable) => {
    groupConfiguration.ValidateDisplayedRoleList(dataTable)
})

Then('I should see the left menu bar is displayed with below item',() => {

})

When('I click on Delete button where user email {string}',(email:string) => {
    groupConfiguration.element.userEmailBlock().contains(email).parent().find('[data-cy="role-user-delete-button"]').click()
})

Then('I should see the email {string} is removed',(email:string) => {
    groupConfiguration.element.userEmailBlock().contains(email).should('not.exist')
})

Then('I cant access to this event, the {string} Message is visibile',(message:string) => {
    groupConfiguration.element.notAllowMessage().should('be.visible').and('contain', message);

})