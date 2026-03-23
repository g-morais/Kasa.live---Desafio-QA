import { test } from '@playwright/test';
import { LoginPage } from '../pages/LoginPage';
import { FavoritosPage } from '../pages/FavoritosPage';
import { PartidasPage } from '../pages/PartidasPage';

let loginPage: LoginPage;
let favoritosPage: FavoritosPage
let partidasPage: PartidasPage;
test.beforeEach(async ({ page }) => {
    loginPage = new LoginPage(page);
    favoritosPage = new FavoritosPage(page);
    partidasPage = new PartidasPage(page);
    await loginPage.realizarLoginComSucesso('guilhermeflowupqa@gmail.com', '123456');
    await loginPage.validarSeLoginFoiRealizadoComSucesso();
});

test('Deve acessar a página de favoritos', async ({ page }) => {
    await favoritosPage.abrirPaginaFavoritos();
    await favoritosPage.validarPaginaCarregada();
});

test('Deve acessar a página de favoritos pelo menu', async ({ page }) => {
    await favoritosPage.abriPaginaFavoritosPeloMenu();
    await favoritosPage.validarPaginaCarregada();
});

test('Validar se a partida foi adicionada aos favoritos', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await partidasPage.validarPaginaCarregada();
    await partidasPage.mudarParaMenuLista();
    await partidasPage.favoritarPartidaPelaLista();
    await favoritosPage.abriPaginaFavoritosPeloMenu();
    await favoritosPage.validarPaginaCarregada();
    await favoritosPage.validarPartidaFavoritada(true);
    await favoritosPage.mudarParaMenuListaNosFavoritos();
    await favoritosPage.clicarNoBotaoDosFavoritos();
});

test('Validar se a partida foi removida dos favoritos', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await partidasPage.validarPaginaCarregada();
    await partidasPage.mudarParaMenuLista();
    await partidasPage.favoritarPartidaPelaLista();
    await favoritosPage.abriPaginaFavoritosPeloMenu();
    await favoritosPage.validarPaginaCarregada();
    await favoritosPage.validarPartidaFavoritada(true);
    await favoritosPage.mudarParaMenuListaNosFavoritos();
    await favoritosPage.clicarNoBotaoDosFavoritos();
    await favoritosPage.mudarParaMenuGradeNosFavoritos();
    await favoritosPage.validarPartidaFavoritada(false);

});

test('Validar se o toggle "Partidas favoritas" está ocultando as partidas favoritas', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await partidasPage.validarPaginaCarregada();
    await partidasPage.mudarParaMenuLista();
    await partidasPage.favoritarPartidaPelaLista();
    await favoritosPage.abriPaginaFavoritosPeloMenu();
    await favoritosPage.validarPaginaCarregada();
    await favoritosPage.validarPartidaFavoritada(true);
    await favoritosPage.desativarFiltroFavoritos();
    await favoritosPage.validarPartidaFavoritada(false);
    await favoritosPage.validarMensagemSemResultados();
    await favoritosPage.ativarFiltroFavoritos();
    await favoritosPage.mudarParaMenuListaNosFavoritos();
    await favoritosPage.clicarNoBotaoDosFavoritos();
});

test('Validar se o toggle "Partidas favoritas" está exibindo as partidas favoritas', async ({ page }) => {
    await partidasPage.abrirPaginaPartidas();
    await partidasPage.validarPaginaCarregada();
    await partidasPage.mudarParaMenuLista();
    await partidasPage.favoritarPartidaPelaLista();
    await favoritosPage.abriPaginaFavoritosPeloMenu();
    await favoritosPage.validarPaginaCarregada();
    await favoritosPage.validarPartidaFavoritada(true);
    await favoritosPage.desativarFiltroFavoritos();
    await favoritosPage.ativarFiltroFavoritos();
    await favoritosPage.validarPartidaFavoritada(true);
    await favoritosPage.mudarParaMenuListaNosFavoritos();
    await favoritosPage.clicarNoBotaoDosFavoritos();
});