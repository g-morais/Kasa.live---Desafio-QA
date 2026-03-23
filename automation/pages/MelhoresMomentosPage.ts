import { expect } from '@playwright/test';
import { BasePage } from './BasePage';

export class MelhoresMomentosPage extends BasePage {
  async abrirPaginaMelhoresMomentos() {
    await this.page.goto('/melhores-momentos');

    await expect(
      this.page.getByRole('heading', { name: /Melhores Momentos das partidas Finalizadas/i })
    ).toBeVisible();
  }

  async abrirPaginaMelhoresMomentosPeloMenu() {
    await this.page.locator('[data-cy="link/melhores-momentos"]').click();

    await expect(
      this.page.getByRole('heading', { name: /Melhores Momentos das partidas Finalizadas/i })
    ).toBeVisible();
  }

  obterTituloPartida(tituloPartida: string) {
    return this.page.getByText(tituloPartida, { exact: true });
  }

  obterCardMelhoresMomentos(tituloPartida: string) {
    return this.obterTituloPartida(tituloPartida)
      .locator('xpath=ancestor::div[contains(@class,"chakra-stack")]')
      .first();
  }

  async validarCardMelhoresMomentosVisivel(tituloPartida: string) {
    await expect(this.obterCardMelhoresMomentos(tituloPartida)).toBeVisible({ timeout: 10000 });
  }

  async clicarNoCardMelhoresMomentos(tituloPartida: string) {
    const titulo = this.obterTituloPartida(tituloPartida);

    await expect(titulo).toBeVisible({ timeout: 10000 });
    await titulo.scrollIntoViewIfNeeded();
    await titulo.click();
  }

  async validarPlayerAberto() {
    await expect(
      this.page.locator('[role="dialog"]:visible, iframe:visible, video:visible')
    ).toBeVisible({ timeout: 15000 });
  }

  async validarIframeYoutubeVisivel() {
    await expect(
      this.page.locator(
        'iframe[src*="youtube.com"]:visible, iframe[src*="youtube-nocookie.com"]:visible, iframe[title*="YouTube"]:visible'
      )
    ).toBeVisible({ timeout: 15000 });
  }

  obterSecaoFiltroTimes() {
    return this.page
      .getByRole('button', { name: /Times/i })
      .locator('xpath=ancestor::div[contains(@class,"chakra-accordion__item")]')
      .first();
  }

  async expandirFiltroTimes() {
    const botaoTimes = this.page.getByRole('button', { name: /Times/i });

    await expect(botaoTimes).toBeVisible({ timeout: 10000 });

    const expandido = await botaoTimes.getAttribute('aria-expanded');

    if (expandido !== 'true') {
      await botaoTimes.click();
    }
  }

  async preencherFiltroTime(nomeTime: string) {
    const campoPesquisar = this.obterSecaoFiltroTimes().getByPlaceholder('Pesquisar');

    await expect(campoPesquisar).toBeVisible({ timeout: 10000 });
    await campoPesquisar.fill(nomeTime);
  }

  async selecionarTime(nomeTime: string) {
  const secaoTimes = this.obterSecaoFiltroTimes();

  const itemTime = secaoTimes.locator('div').filter({
    has: this.page.getByText(nomeTime, { exact: true })
  }).filter({
    has: this.page.locator('input[type="checkbox"]')
  }).first();

  await expect(itemTime).toBeVisible({ timeout: 10000 });

  const checkbox = itemTime.locator('input[type="checkbox"]').first();

  try {
    await checkbox.check({ force: true });
  } catch {
    await itemTime.locator('.chakra-checkbox__control').first().click();
  }
}
obterSecaoFiltroCampeonatos() {
  return this.page
    .getByRole('button', { name: /Campeonatos/i })
    .locator('xpath=ancestor::div[contains(@class,"chakra-accordion__item")]')
    .first();
}

async expandirFiltroCampeonatos() {
  const botaoCampeonatos = this.page.getByRole('button', { name: /Campeonatos/i });

  await expect(botaoCampeonatos).toBeVisible({ timeout: 10000 });

  const expandido = await botaoCampeonatos.getAttribute('aria-expanded');

  if (expandido !== 'true') {
    await botaoCampeonatos.click();
  }
}

async preencherFiltroCampeonato(nomeCampeonato: string) {
  const campoPesquisar = this.obterSecaoFiltroCampeonatos().getByPlaceholder('Pesquisar');

  await expect(campoPesquisar).toBeVisible({ timeout: 10000 });
  await campoPesquisar.fill(nomeCampeonato);
}

async selecionarCampeonato(nomeCampeonato: string) {
  const secaoCampeonatos = this.obterSecaoFiltroCampeonatos();

  const itemCampeonato = secaoCampeonatos.locator('div').filter({
    has: this.page.getByText(nomeCampeonato, { exact: true })
  }).filter({
    has: this.page.locator('input[type="checkbox"]')
  }).first();

  await expect(itemCampeonato).toBeVisible({ timeout: 10000 });

  const checkbox = itemCampeonato.locator('input[type="checkbox"]').first();

  try {
    await checkbox.check({ force: true });
  } catch {
    await itemCampeonato.locator('.chakra-checkbox__control').first().click();
  }
}

  async validarMensagemSemResultados() {
    await expect(
      this.page.getByText(
        'Sem resultados para os melhores momentos das partidas finalizadas com os filtros atuais aplicados.',
        { exact: true }
      )
    ).toBeVisible({ timeout: 10000 });
  }
}