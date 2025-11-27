import { DataTable, Then, When } from '@badeball/cypress-cucumber-preprocessor';
import { accessMinisite } from 'src/pages/advaned-mini-wedsite/access-minisite-page.page';
import { guestCompanions } from 'src/pages/advaned-mini-wedsite/guest-companion.page';

When('I visit minisite page', () => {
  accessMinisite.visitHybridMinisite();
});

When('I visit manager minisite page', () => {
  accessMinisite.visitOnsiteMinisite();
});

When('I visit member minisite page', () => {
  accessMinisite.visitMemberMinisite();
});

Then('I should see {string} Tab, {string} tab and {string} Tab is displayed', (content: string, subsribeForm: string, survey: string) => {
  accessMinisite.validateDisplayedPage(content, subsribeForm, survey);
});

When('I click on Language Dropdown and choose {string} option', (option: string) => {
  accessMinisite.clickAndChooseLanguageOpton(option);
});

When('I click on {string} tab', (subscribeTab: string) => {
  accessMinisite.element.minisiteTab().contains(subscribeTab).click();
});

Then('I should see Subscribe form button have name {string}', (buttonName: string) => {
  accessMinisite.element.subcribeFormButton().should('contain', buttonName);
});

Then('The Companion field should have title name {string}', (companionHeader: string) => {
  accessMinisite.element.companionTitle().should('contain', companionHeader);
});

When('I click on Plus button', () => {
  accessMinisite.element.plusButton().should('be.visible').should('not.be.disabled').wait(1000).click().wait(1000);
});

When('I input on companion field with below information', (dataTable: DataTable) => {
  accessMinisite.inputFirstCompanionField(dataTable);
});

When('I input on second companion field wit below information', (dataTable: DataTable) => {
  accessMinisite.inputSecondCompanionField(dataTable);
});

When('I input on third companion field wit below information', (dataTable: DataTable) => {
  accessMinisite.inputThirdCompanionField(dataTable);
});

Then('I should see the first Companion Label have name {string}', (companionLabel: string) => {
  accessMinisite.element.firstCompanionLabe().should('contain', companionLabel);
});

When('I click on second companion button', () => {
  accessMinisite.element.companionLabel().click();
});

When('I click on third companion button', () => {
  accessMinisite.element.thirdCompanionLabel().click();
});

When('I select Video Conference onption on type of attendance dropdow', () => {
  accessMinisite.element.attendanceDropdown().select(1);
});

Then('The video camera icon is visibe where guest email {string}', (email: string) => {
  guestCompanions.element
    .guestRow()
    .find('[data-cy="email-block"]')
    .contains(email)
    .parents('tr')
    .find('[data-cy="subscribed-checkbox"]')
    .parent()
    .find('span.video-conference')
    .should('be.visible');
});

When('I input on the companion field with following information',(dataTable:DataTable) => {
  dataTable.hashes().forEach((item) => {
    cy.get('#sq_126i').scrollIntoView().type(item.firstName);
    cy.get('#sq_127i').type(item.lastName);
    cy.get('#sq_129i').type(item.email);
    cy.get('#sq_131i').should('not.be.disabled').click().type(`${item.company}{enter}`);
  })
})

When('I click on option 1 input of {string} field on Companion Form',(field:string) => {
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="radiogroup"]').find('input[type="radio"]').first().click()
})

When('I check on item input on {string} field on Companion Form', (field:string) => {
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="listbox"]').find('input[type="checkbox"]').first().check()
})

When('I click on {string} option on {string} field on Companion Form',(option:string, field:string) =>{
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="textbox"]').find('label').contains(option).click()
})

When('I click on {string} dropdown and select first option on Companion Form', (field:string) => {
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="combobox"]').find('input[role="combobox"]').should('be.visible').click({force:true})
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="combobox"]').find('ul[role="listbox"] li').first().click()
})
        
When('I click on {string} dropdown and select first and last option on Companion Form', (field:string) =>{
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="combobox"]').find('input[role="combobox"]').should('be.visible').click({force:true})
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="combobox"]').find('ul[role="listbox"] li').first().click({force:true})
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="combobox"]').find('ul[role="listbox"] li').last().click({force:true})
  cy.window().then((win) => {
    const x = win.innerWidth - 10; 
    const y = win.innerHeight / 2; 
    cy.get('body').click(x, y,{force:true});
  });
  
})
        
When('I click on {string} toogle button on Companion Form',(field:string) =>{
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="textbox"]').find('div.sv-boolean__switch').click()
})
        
When('I select collumn 1 on first row and collum 2 on second row on {string} field on Companion  Form',(field:string) => {
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="textbox"]').find('input[type="radio"]').first().click()
  cy.get('span.sv-string-viewer').contains(field).parents('div[role="textbox"]').find('input[type="radio"]').eq(5).click()
})
        
When('I input {string} on {string} input on Companion  Form', (content:string, field:string) => {
  cy.get('span.sv-string-viewer').contains(field).parents('div.sv_qstn').find('input').type(content)
})