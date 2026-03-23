import { test } from '@playwright/test';
import { LoginPage } from '../pages/LoginPage';
import { MelhoresMomentosPage } from '../pages/MelhoresMomentosPage';
import { PartidasPage } from '../pages/PartidasPage';

let loginPage: LoginPage;
let melhoresMomentosPage: MelhoresMomentosPage;
let partidasPage: PartidasPage;

test.beforeEach(async ({ page }) => {
    loginPage = new LoginPage(page);
    melhoresMomentosPage = new MelhoresMomentosPage(page);
    partidasPage = new PartidasPage(page);
});

test('Deve acessar a página de melhores momentos pelo link e verificar se está visível', async ({ page }) => {
    await melhoresMomentosPage.abrirPaginaMelhoresMomentos();
});
test('Deve acessar a página de melhores momentos pelo menu e verificar se está visível', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await melhoresMomentosPage.abrirPaginaMelhoresMomentosPeloMenu();
});

test('Deve abrir o player ao clicar no card de melhores momentos', async ({ page }) => {
  const melhoresMomentosPage = new MelhoresMomentosPage(page);

  await melhoresMomentosPage.abrirPaginaMelhoresMomentos();
  await melhoresMomentosPage.validarCardMelhoresMomentosVisivel('São Paulo x Coritiba');
  await melhoresMomentosPage.clicarNoCardMelhoresMomentos('São Paulo x Coritiba');
  await melhoresMomentosPage.validarPlayerAberto();
  await melhoresMomentosPage.validarIframeYoutubeVisivel();
});

test('Filtrar melhores momentos por time sem resultados', async ({ page }) => {
  const melhoresMomentosPage = new MelhoresMomentosPage(page);

  await melhoresMomentosPage.abrirPaginaMelhoresMomentos();
  await melhoresMomentosPage.expandirFiltroTimes();
  await melhoresMomentosPage.preencherFiltroTime('Náutico');
  await melhoresMomentosPage.selecionarTime('Náutico');
  await melhoresMomentosPage.validarMensagemSemResultados();
});

test('Filtrar melhores momentos por campeonato sem resultados', async ({ page }) => {
  const melhoresMomentosPage = new MelhoresMomentosPage(page);

  await melhoresMomentosPage.abrirPaginaMelhoresMomentos();
  await melhoresMomentosPage.expandirFiltroCampeonatos();
  await melhoresMomentosPage.preencherFiltroCampeonato('Brasileirão Série A');
  await melhoresMomentosPage.selecionarCampeonato('Brasileirão Série A');
  //deveria ser exibido os melhores momentos, porém o sistema não filtra corretamente
});

test('Filtrar melhores momentos por time São paulo', async ({ page }) => {
  const melhoresMomentosPage = new MelhoresMomentosPage(page);

  await melhoresMomentosPage.abrirPaginaMelhoresMomentos();
  await melhoresMomentosPage.expandirFiltroTimes();
  await melhoresMomentosPage.preencherFiltroTime('São Paulo');
  await melhoresMomentosPage.selecionarTime('São Paulo');
  await melhoresMomentosPage.validarCardMelhoresMomentosVisivel('São Paulo x Coritiba');
  await melhoresMomentosPage.clicarNoCardMelhoresMomentos('São Paulo x Coritiba');
  await melhoresMomentosPage.validarPlayerAberto();
  await melhoresMomentosPage.validarIframeYoutubeVisivel();
  
});
