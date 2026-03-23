// tests/header/filtros.spec.ts

import { test } from '@playwright/test';
import { PartidasPage } from '../../pages/PartidasPage';


let partidasPage: PartidasPage;

test.beforeEach(async ({ page }) => {
    partidasPage = new PartidasPage(page)
});

test('Deve exibir apenas partidas que contenham o Real Madrid com click nas sugestões', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.preencherFiltroTime('Real Madrid');
  await partidasPage.validarSugestaoTimeVisivel('Real Madrid');
  await partidasPage.clicarNaSugestaoTime('Real Madrid');
  await partidasPage.validarQueExistemPartidasExibidas();
  await partidasPage.validarQueTodasAsPartidasContemOTime('Real Madrid');
});

test('Deve exibir mensagem de "Nenhuma partida encontrada" ao pesquisar por um time inexistente', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.preencherFiltroTime('TimeInexistente123');
  await partidasPage.clicarNoBotaoPesquisar();
  await partidasPage.ValidarMensagemSemresultadosPartidas();
  
});

test('Deve exibir apenas partidas que contenham o campeonato Brasileirão série A', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await partidasPage.validarPaginaCarregada();
    await partidasPage.preencherFiltroCampeonato('Brasileirão Série A');
    await partidasPage.clicarNaSugestaoCampeonato('Brasileirão Série A');
    await partidasPage.validarQueExistemPartidasExibidas();
    await partidasPage.validarQueTodasAsPartidasContemOCampeonato('Brasileirão Série A');
});

test('Deve exibir mensagem de "Nenhuma partida encontrada" ao pesquisar por um campeonato inexistente', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.preencherFiltroCampeonato('CampeonatoInexistente123');
  await partidasPage.clicarNoBotaoPesquisar();
  await partidasPage.ValidarMensagemSemresultadosPartidas();
  
});

test('Deve exibir apenas partidas que esteja na data selecionada', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await partidasPage.validarPaginaCarregada();
    await partidasPage.preencherFiltroDataRange( 'março 2025', '15', 'março 2025','16');
  await partidasPage.clicarNoBotaoPesquisar();
  await partidasPage.clickNoCardDaPartida();
  await partidasPage.validarDataDaPartidaNoModal('16/03/2025');
  

});

test('Deve exibir mensagem de "Nenhuma partida encontrada" ao pesquisar por uma data inexistente', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await partidasPage.validarPaginaCarregada();
    await partidasPage.preencherFiltroDataRange( 'março 2026', '15', 'março 2026','16');
  await partidasPage.clicarNoBotaoPesquisar();
  await partidasPage.ValidarMensagemSemresultadosPartidas();

});

test('Deve pesquisar partidas pelo filtro streaming', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();

  await partidasPage.preencherFiltroStreaming('ESPN');

  await partidasPage.clicarNoBotaoPesquisar();

  await partidasPage.validarFiltroStreamingMantido('ESPN');
});

test('Deve exibir mensagem de "Nenhuma partida encontrada" ao pesquisar por um streaming inexistente', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();
  await partidasPage.preencherFiltroStreaming('StreamingInexistente123');
  await partidasPage.clicarNoBotaoPesquisar();
  await partidasPage.ValidarMensagemSemresultadosPartidas();
});

test('Deve exibir a partida com os dados esperados', async ({ page }) => {
  await partidasPage.abrirPaginaPartidas();
  await partidasPage.validarPaginaCarregada();

  await partidasPage.preencherFiltroTime('Real Madrid');
  await partidasPage.preencherFiltroCampeonato('LaLiga');
  await partidasPage.preencherFiltroDataRange('março 2025', '28', 'março 2025', '29');
  await partidasPage.preencherFiltroStreaming('ESPN');
  await partidasPage.clicarNoBotaoPesquisar();
  await partidasPage.clicarOnblur();
  await partidasPage.clickNoCardDaPartida();
  await partidasPage.validarDadosDaPartidaNoModal(
    '29/03/2025',
    'LaLiga',
    'Real Madrid'
  );
});