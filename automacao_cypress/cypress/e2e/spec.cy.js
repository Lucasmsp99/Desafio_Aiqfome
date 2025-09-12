///  <reference types="cypress"/>

describe('Testando com cypress', () => {
  beforeEach(() => {
    cy.visit('https://opensource-demo.orangehrmlive.com/web/index.php/auth/login')
    cy.viewport(1920, 919);
  });
  
//CE01: Efetuar o Login sem erros 
  it('Login com sucesso', () => {
  cy.get('[name="username"]').type("Admin");
  cy.get('[name="password"]').type("admin123");
  cy.get('.oxd-button').click();
  cy.contains('Dashboard');

});

//CE03: Efetuar o login com usuario que não existe
  it('Login com erro', () => {
  cy.get('[name="username"]').type("Ademir");
  cy.get('[name="password"]').type("ademir123");
  cy.get('.oxd-button').click();
  cy.contains('Invalid credentials');

});

//CE02: Efetuar o login sem erros e quando se deparar com o dashboard selecionar a opção Admin e encontra a tesxto Admin
  it('Acessar aba Admin', () => {
  cy.get('[name="username"]').type("Admin");
  cy.get('[name="password"]').type("admin123");
  cy.get('.oxd-button').click();
  cy.get('[href="/web/index.php/admin/viewAdminModule"]').click();
  cy.contains('Admin');

  });

  it.only('Acessar aba Admin e adicionar um nova administrador', () => {
  cy.get('[name="username"]').type("Admin");
  cy.get('[name="password"]').type("admin123");
  cy.get('.oxd-button').click();
  cy.get('[href="/web/index.php/admin/viewAdminModule"]').click();
  // Click on <button> " Add"
  cy.get('.oxd-button--secondary:nth-child(1)').click();

  cy.get(':nth-child(1) > .oxd-input-group > :nth-child(2) > .oxd-select-wrapper > .oxd-select-text > .oxd-select-text--after > .oxd-icon').click();

  cy.get(':nth-child(1) > .oxd-grid-2 > :nth-child(1)')(contains ('Admin')).click();

  });

});