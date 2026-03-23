import { test } from '@playwright/test';
import { LoginPage } from '../../pages/LoginPage';

let loginPage: LoginPage;

test.beforeEach(async ({ page }) => {
    loginPage = new LoginPage(page)
});


test('Deve logar com sucesso', async ({ page }) => {
 await loginPage.realizarLoginComSucesso('guilhermeflowupqa@gmail.com', '123456');
 await loginPage.validarSeLoginFoiRealizadoComSucesso();
});

test('Deve exibir mensagem de erro ao tentar logar com senha incorreta', async ({ page }) => {
  await loginPage.realizarLoginComSucesso('guilhermeflowupqa@gmail.com', 'SenhaErrada123');
  await loginPage.validarSeSenhaIncorreta();
});