class GuestList  {
    elements = {
        statusSection:() =>  cy.get('[data-cy="status"]'),
        guestAccompanyingInformationSection: () => cy.get('[data-cy="guest_and_accompanying_information"]'),
        mainGuestSection:() => cy.get('[data-cy="main_guest"]'),
        guestAdvisorSection: () => cy.get('[data-cy="guest_advisor"]'),
        reversedSessionSection: () => cy.get('[data-cy="reserved_session"]'),
        participatedSessionSection :() => cy.get('[data-cy="participated_session"]'),
        guestListSection: () => cy.get('[data-cy="guest_list"]'),
        guestListBlock:() => cy.get('[data-cy="Guest List"]'),
        frLabelInput:() => cy.get('[data-cy="label-fr-input"]'),
        deLabelInput:() => cy.get('[data-cy="label-de-input"]'),
        enLabelInput:() => cy.get('[data-cy="label-en-input"]'),
        itLabelInput:() => cy.get('[data-cy="label-it-input"]'),
        newSection:() => cy.get('[data-cy="newsection"]'),
        guestFormField:() =>cy.get('[data-cy="guests_form"] li'),
        companionFormField: () => cy.get('[data-cy="guests_form"] li'),
        updateSectionField: () => cy.get('[data-cy="updatesection"] li'),
        updateSection: () => cy.get('ul[data-cy="updatesection"]'),
    }

    dragFieldWithinSection(field1:string,field2:string){
        this.elements.guestFormField().contains(field1).parents('li').as('target');
        this.elements.guestFormField().contains(field2).parents('li').as('drop');
        cy.get('@target').drag('@drop');
    }

    dragFieldWithinNewSection(field1:string,field2:string){
        this.elements.updateSectionField().contains(field1).parents('li').as('target');
        this.elements.updateSectionField().contains(field2).parents('li').as('drop');
        cy.get('@target').drag('@drop');
    }


    verifyDragFieldWithinSection(field1:string,field2:string){
        cy.get('[data-cy="guests_form"] li .field-label').then($items => {
            const texts = $items.toArray().map(el => el.innerText.trim());
            const indexT = texts.indexOf(field1);
            const indexA = texts.indexOf(field2);
            expect(indexT).to.be.lessThan(indexA);
        });
    }


    verifyDragFieldWithinNewSection(field1:string,field2:string){
        cy.get('ul[data-cy="updatesection"] li').then($items => {
            const texts = $items.toArray().map(el => el.innerText.trim());
            const indexT = texts.indexOf(field1);
            const indexA = texts.indexOf(field2);
            expect(indexT).to.be.lessThan(indexA);
        });
    }

    dragFieldToAnotherSection(field:string){
        this.elements.guestFormField().contains(field).parents('li').as('target');
        this.elements.companionFormField().as('drop');
        cy.get('@target').drag('@drop');
    }

    dragEntireSection(){
        this.elements.statusSection().parents().find('svg.drag-icon').as('target');
        this.elements.guestAccompanyingInformationSection().as('drop');
        cy.get('@target').drag('@drop');
    }

    verifyColumnPositionChanged(){
        cy.get('tr.parent-header th div span.group-name') 
        .then($spans => {
          const sections = $spans.toArray().map(span => span.innerText.trim());
          const guestAndInfoIndex = sections.indexOf('Guest and accompanying information');
          const statusIndex = sections.indexOf('Status');
          expect(statusIndex).to.be.greaterThan(guestAndInfoIndex);
        });
    }

    verifyDragEntireSection(){
        cy.get('.row.g-4 .col').then($cols => {
            const sections = $cols.toArray().map(col => 
              col.querySelector('.config-card-header').getAttribute('data-cy')
            );
            const paidTicketingIndex = sections.indexOf('guest_and_accompanying_information');
            const statusIndex = sections.indexOf('status');
            expect(statusIndex).to.be.greaterThan(paidTicketingIndex);
          });
    }

    dragFieldToNewSection(field:string){
        this.elements.guestFormField().contains(field).scrollIntoView().parents('li').as('target');
        this.elements.updateSection().as('drop'); 
        cy.get('@target').drag('@drop');
        cy.wait(1000) // wait for the drag to complete
    }

    validateDisplayDefaultSection(){
        this.elements.statusSection().should('exist')
        this.elements.guestAccompanyingInformationSection().should('exist')
        this.elements.mainGuestSection().should('exist')
        this.elements.guestAdvisorSection().should('exist')
        this.elements.reversedSessionSection().should('exist')
        this.elements.participatedSessionSection().should('exist')
    }

    typeSectionLabel(label:string) {
        this.elements.frLabelInput().clear().type(label)
        this.elements.deLabelInput().clear().type(label)
        this.elements.enLabelInput().clear().type(label)
        this.elements.itLabelInput().clear().type(label)
    }

    clickEyeIcon(field:string, section:string){
        cy.get(`ul[data-cy="${section}"]`).contains(field).parent().find('svg.fa-eye').click()
    }

    verifyHiddenField(field:string, section:string){
        cy.get(`[data-cy="${field}"]`).should('not.exist')
    }
    
    clickEyeSlashIcon(field:string, section:string){
        cy.get(`ul[data-cy="${section}"] li`).contains(field).parent().find('svg.fa-eye-slash').click()
    }

    verifyShownField(field:string,section:string){
        cy.get(`span[title="${field}"]`).should('exist')
    }
}
export const guestList = new GuestList