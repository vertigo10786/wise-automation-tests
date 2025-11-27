import { Then, When } from "@badeball/cypress-cucumber-preprocessor";
import { guestList } from "src/pages/event/guest-list.page";
import { eventSession } from "src/pages/event/sessions.page";

Then('I should see the Default sections be displayed',() => {
    guestList.validateDisplayDefaultSection()
})

When('I click on the Guest Information config button',() => {
    cy.clickElement('[data-cy="guest-information-config-button"]')
})

When('I click on the Eye Icon in the Status Section',() => {
    guestList.elements.statusSection().first().find('svg.fa-eye').click()
})

When('I click on the back button on the Guest Config page',() => {
    cy.clickElement('[data-cy="back-button"]')
})

Then('The Status Section is hidden',() => {
    guestList.elements.statusSection().should('not.exist')
})

When('I click on the Eye-slash Icon in the Status Section',() => {
    guestList.elements.statusSection().find('svg.fa-eye-slash').click()
})

Then('The Status Section is shown',() => {
    guestList.elements.statusSection().should('exist')
})

 When('I click on the Eye Icon in the Guest List field under the Status Section', () => {
    guestList.elements.guestListSection().parent().find('svg.fa-eye').click()
 })

Then('The Guest List field in the Status Section is hidden',() => {
    guestList.elements.guestListBlock().should('not.exist')
})

When('I click on the Eye-slash Icon in the Guest List field under the Status Section', () => {
    guestList.elements.guestListSection().parent().find('svg.fa-eye-slash').click()
 })

Then('The Guest List field in the Status Section is shown',() => {
    guestList.elements.guestListBlock().should('exist')
})

Then('The disabled field on status Section cannot moved', () => {
    guestList.elements.statusSection().parent().find('ul > li').each(($el) => {
        cy.wrap($el).should('have.class', 'disabled-move');
      });
})

When('I drag {string} field to {string} field on the Guest form section',(field1:string, field2:string) => {
   guestList.dragFieldWithinSection(field1,field2)
})

When('I drag {string} field to {string} field on the new section',(field1:string, field2:string) => {
    guestList.dragFieldWithinNewSection(field1,field2)
 })

Then('The drag {string} field to {string} field should be reordered successfully',(field1:string, field2:string) => {
   guestList.verifyDragFieldWithinSection(field1,field2)
})

Then('The drag {string} field to {string} field on the new section should be reordered successfully',(field1:string, field2:string) => {
    guestList.verifyDragFieldWithinNewSection(field1,field2)
 })

When('I drag {string} field to Companion Form section', (field:string) => {
    guestList.dragFieldToAnotherSection(field)
})

Then('The {string} field should appear in the Companion form section', (field:string) => {
    guestList.elements.companionFormField().contains(field).should('exist')
})

When('I drag Status Section to Guest Accompanying Section',() =>{
    guestList.dragEntireSection()
})

Then('The drag should be reordered successfully',() => {
   guestList.verifyDragEntireSection()
})

Then('The column position should be changed', () => {
    guestList.verifyColumnPositionChanged()
})

Then('I should see the default Section can not delete',() => {
    guestList.elements.statusSection().parents().find('[data-cy="delete-button"]').should('have.attr','disabled')
})

When('I click on the Edit button on the Status Section', () => {
    guestList.elements.statusSection().find('svg[data-icon="pen"]').click()

})

When('I select a yellow background color and red text color',() => {
     eventSession.element.colorField().first().find('li[aria-label="color:#FFEBAB"]').click();
     eventSession.element.colorField().last().find('li[aria-label="color:#D33115"]').click();
})

When('I click on the update button on update section modal',() => {
    cy.clickElement('[data-cy="create-guest-info-config-section-button"]')
})

Then('The color change has been applied on the Status Section', () => {
    guestList.elements.statusSection().should('have.css','background-color','rgb(255, 235, 171)')
    guestList.elements.statusSection().find('h5.section-label').should('have.css','color','rgb(211, 49, 21)')
})

When('I click on the Add Section button',() => {
    cy.clickElement('[data-cy="add-section-button"]')
})

When('I input {string} on Label input', (label:string) => { 
    guestList.typeSectionLabel(label)
})

When('I click on the Add button on Create Section modal', () => {
    cy.clickElement('[data-cy="create-guest-info-config-section-button"]')
})

Then('The new section {string} is displayed in the guest list table', (section:string) => {
    guestList.elements.newSection().should('exist')
})

When('I click on the Edit button on the Status Section in the {string} session',(sectionName:string) => {
    cy.get(`[data-cy="${sectionName}"]`).find('svg[data-icon="pen"]').click()
})

When('I drag {string} field to new create section',(field:string) => {
    guestList.dragFieldToNewSection(field)
})

Then('The {string} field should appear in the new section', (field:string) => {
    guestList.elements.updateSectionField().contains(field).should('exist')
})

When('I click on the Eye Icon in the {string} field under the {string} Section', (field:string, section:string) => {
    guestList.clickEyeIcon(field,section)
})

Then('The {string} field in the {string} Section is hidden', (field:string, section:string) => {
    guestList.verifyHiddenField(field,section)
})

When('I click on the Eye-slash Icon in the {string} field under the {string} Section', (field:string, section:string) => {
    guestList.clickEyeSlashIcon(field,section)
})

Then('The {string} field in the {string} Section is shown', (field:string, section:string) => {
    guestList.verifyShownField(field,section)
    // cy.get('[data-cy="question1"]').contains(field).should('exist')
})

When('I click on the Delete in the {string} Section',(section:string) =>{
    guestList.elements.updateSection().parent().find('[data-cy="delete-button"]').click()
})

Then('The {string} Section is removed',(section:string) => {
    guestList.elements.updateSection().should('not.exist')
})

When('I click on the toggle button in the status section', () => {
    guestList.elements.statusSection().find('span.toggle-group').click()
})

When('I click on the plus button in the status section', () => {
    cy.get('th.status button').click()
})

Then('The Guest table is displayed without guest data. {string} message is shown',(message:string) => {
    cy.get('p[data-test="no-guest-text-indication"]').contains(message).should('be.visible')
})