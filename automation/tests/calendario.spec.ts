import { test } from '@playwright/test';
import { LoginPage } from '../pages/LoginPage';
import { PartidasPage } from '../pages/PartidasPage';
import { CalendarioPage } from '../pages/CalendarioPage';

let loginPage: LoginPage;
let partidasPage: PartidasPage;
let calendarioPage: CalendarioPage;
test.beforeEach(async ({ page }) => {
    loginPage = new LoginPage(page);
    partidasPage = new PartidasPage(page);
    calendarioPage = new CalendarioPage(page);
    await loginPage.realizarLoginComSucesso('guilhermeflowupqa@gmail.com', '123456');
    await loginPage.validarSeLoginFoiRealizadoComSucesso();
});

test('Deve acessar a página de calendário', async ({ page }) => {
    await calendarioPage.abrirPaginaCalendario();
});

test('Deve acessar a página de calendário pelo menu', async ({ page }) => {
    await calendarioPage.abrirPaginaCalendarioPeloMenu();
});

test('Selecionar uma data no calendário navegando entre os meses e validar mensagem de resultado não encontrado', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await calendarioPage.abrirPaginaCalendarioPeloMenu();
  await calendarioPage.preencherFiltroDataRange('março 2025', '28');
  await calendarioPage.validarMensagemSemResultados();
});

test('Encontrar partida adicionada ao calendário', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.mudarParaMenuLista();
  await partidasPage.adicionarPartidaAoCalendarioPelaLista();
  await calendarioPage.abrirPaginaCalendarioPeloMenu();
  await calendarioPage.preencherFiltroDataRange('maio 2025', '10');
  await calendarioPage.validarPartidaNoDia( 'Minnesota Utd.', 'Inter Miami CF');
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.mudarParaMenuLista();
  //remover a partida do calendário para não impactar outros testes
  await partidasPage.adicionarPartidaAoCalendarioPelaLista();
  
  
});

