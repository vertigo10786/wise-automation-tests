// ***********************************************************
// This example support/e2e.ts is processed and
// loaded automatically before your test files.
//
// This is a great place to put global configuration and
// behavior that modifies Cypress.
//
// You can change the location of this file or turn off
// automatically serving support files with the
// 'supportFile' configuration option.
//
// You can read more here:
// https://on.cypress.io/configuration
// ***********************************************************

// Import commands.js using ES2015 syntax:
import './commands';
import 'cypress-real-events';
import 'cypress-iframe';
require('cy-verify-downloads').addCustomCommand();
require('@4tw/cypress-drag-drop');

Cypress.on('uncaught:exception', (err) => {
  /* returning false here prevents Cypress from failing the test */
  // if (err.message.includes("ResizeObserver loop limit exceeded")) {
  //     return false
  // } else {
  // if (err.message.includes("Cannot read properties of undefined")) {
  return false;
  // }
});

Cypress.on('window:before:load', (win) => {
  win.onbeforeunload = null;
  win.addEventListener('beforeunload', (event) => {
    event.stopImmediatePropagation();
  });
});
// Alternatively you can use CommonJS syntax:
// require('./commands')
