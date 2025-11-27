export interface StringToCypressElementObject {
    [key: string] : Cypress.Chainable<JQuery<HTMLElement>>;
}