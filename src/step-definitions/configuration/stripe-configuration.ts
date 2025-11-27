import { When } from '@badeball/cypress-cucumber-preprocessor';
import { adminPage } from 'src/pages/Admin/admin.page';

When('I click on Stripe configuration item on left menubar', () => {
   adminPage.elements.stripeConfigurationItem().click();
});

When('I input {string} on Publishable key input', (key: string) => {
   adminPage.elements.publishableKeyInput().clear().type(key);
});

When('I input {string} on secret key input', (key: string) => {
   adminPage.elements.secretKeyInput().clear().type(key);
});
