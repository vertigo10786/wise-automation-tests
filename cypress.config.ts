const { defineConfig } = require('cypress');
const { verifyDownloadTasks } = require('cy-verify-downloads');
const { NodeModulesPolyfillPlugin } = require('@esbuild-plugins/node-modules-polyfill');
const createBundler = require('@bahmutov/cypress-esbuild-preprocessor');
const addCucumberPreprocessorPlugin = require('@badeball/cypress-cucumber-preprocessor').addCucumberPreprocessorPlugin;
const createEsbuildPlugin = require('@badeball/cypress-cucumber-preprocessor/esbuild').createEsbuildPlugin;
require('dotenv').config();

const testFiles = process.env.CYPRESS_SPEC_FILES;
const testFolders = process.env.CYPRESS_SPEC_FOLDERS;

const featureFiles = testFiles ? testFiles.split(',').map((file) => `src/features/**/${file}.feature`) : [];

const featureFolders = testFolders ? testFolders.split(',').map((folder) => `src/features/${folder}/**/*.feature`) : [];

const specPattern = featureFiles.length === 0 && featureFolders.length === 0 ? 'src/features/**/*.feature' : [...featureFiles, ...featureFolders];

module.exports = defineConfig({
  experimentalModifyObstructiveThirdPartyCode: true,
  pageLoadTimeout: 30000,
  chromeWebSecurity: false,

  e2e: {
    setupNodeEvents: async (on, config) => {
      on('task', verifyDownloadTasks);
      const bundler = createBundler({
        plugins: [NodeModulesPolyfillPlugin(), createEsbuildPlugin(config)],
      });
      on('file:preprocessor', bundler);
      await addCucumberPreprocessorPlugin(on, config);
      return config;
    },

    env: {
      baseUrl: `${process.env.CYPRESS_BASE_URL}`,
      superAdminUsername: `${process.env.SUPER_ADMIN_USERNAME}`,
      superAdminPassword: `${process.env.SUPER_ADMIN_PASSWORD}`,
      adminPassword: `${process.env.CYPRESS_ADMIN_PASSWORD}`,
      newPassword: `${process.env.CYPRESS_ADMIN_NEW_PASSWORD}`,
      managerPassword: `${process.env.CYPRESS_TESTING_ACCOUNT_PASSWORD}`,
      guestAdvisorPassword: `${process.env.CYPRESS_TESTING_ACCOUNT_PASSWORD}`,

      MicrosoftcliendId: `${process.env.Microsoft_CliendId}`,
      MicrosoftclientSecret: `${process.env.Microsoft_ClientSecret}`,
      MicrosofturlCallBack: `${process.env.Microsoft_UrlCallBack}`,

      GooglecliendId: `${process.env.Google_CliendId}`,
      GoogleclientSecret: `${process.env.Google_ClientSecret}`,
      GoogleurlCallBack: `${process.env.Google_UrlCallBack}`,

      FacebookcliendId: `${process.env.Facebook_CliendId}`,
      FacebookclientSecret: `${process.env.Facebook_ClientSecret}`,
      FacebookurlCallBack: `${process.env.Facebook_UrlCallBack}`,

      SAMLcliendId: `${process.env.SAML_CliendId}`,
      SAMLclientSecret: `${process.env.SAML_ClientSecret}`,
      SAMLurlCallBack: `${process.env.SAML_UrlCallBack}`,

      WarningMessage: `${process.env.Warning_Message}`,
    },
    testDataFixtureFile: 'testData',
    supportFile: 'src/support/e2e.ts',
    specPattern: [
      'cypress/e2e/pp1-testcase/**/*.feature',
      // 'src/features/01-companies/**/*.feature',
      // 'src/features/02-configuration/**/*.feature',
      // 'src/features/03-Onsite-Event/**/*.feature',
      // 'src/features/04-Simpe-Event/**/*.feature',
      // 'src/features/05-guest-company/**/*.feature',
      // 'src/features/9-event-waiting-list/**/*.feature',
      // 'src/features/guest-advisor/**/*.feature',
      // 'src/features/manager-user/**/*.feature',
      // 'src/features/member-user/**/*.feature',
      // 'src/features/scanning-user/**/*.feature',
      // 'src/features/workflow-user/**/*.feature',

    ],
    // specPattern: ['src/features/**/*.feature'],
    baseUrl: `${process.env.CYPRESS_BASE_URL}`,
    viewportWidth: 1280,
    viewportHeight: 1080,
    chromeWebSecurity: false,
    defaultCommandTimeout: 6000,
    requestTimeout: 5000,
    videoCompression: false,
    videosFolder: 'out/videos',
    screenshotsFolder: 'out/screenshots',
  },
});
