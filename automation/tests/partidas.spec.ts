import { test } from '@playwright/test';
import { PartidasPage } from '../pages/PartidasPage';
import { LoginPage } from '../pages/LoginPage';


let partidasPage: PartidasPage;
let loginPage: LoginPage;

test.beforeEach(async ({ page }) => {
    partidasPage = new PartidasPage(page)
    loginPage = new LoginPage(page);

    await loginPage.realizarLoginComSucesso('guilhermeflowupqa@gmail.com', '123456'); 
    await loginPage.validarSeLoginFoiRealizadoComSucesso();
});

test('Acessar a tela de partidas e validar se a página foi carregada', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
});

test('trocar para o menu de lista e validar se a página foi carregada', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.mudarParaMenuLista();
});

test('Deve adicionar uma partida aos favoritos', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.mudarParaMenuLista();
  await partidasPage.favoritarPartidaPelaLista();
  await partidasPage.favoritarPartidaPelaLista();
});

test('Deve abrir o card da partida e verificar se os dados da partida estão visiveis', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.clickNoCardDaPartida();
  await partidasPage.validarDadosDaPartidaVisiveis(
  true,
  true,
  true  )
});

test('Deve adicionar uma partida ao calendário', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.mudarParaMenuLista();
  await partidasPage.adicionarPartidaAoCalendarioPelaLista();
  await partidasPage.adicionarPartidaAoCalendarioPelaLista();
});



