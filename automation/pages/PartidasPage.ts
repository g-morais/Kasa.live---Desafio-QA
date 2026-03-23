import { expect, Page } from '@playwright/test';
import { BasePage } from './BasePage';

export class PartidasPage extends BasePage {

  async abrirPaginaPartidas() {
    await this.page.goto('/');
  }

  async validarPaginaCarregada() {
    await expect(this.page.getByAltText('home')).toBeVisible();
  }

  async preencherFiltroTime(nomeTime: string) {
    await expect(this.page.locator('#filter-team')).toBeVisible();
    await this.page.locator('#filter-team').fill(nomeTime);
  }

  async validarQueExistemPartidasExibidas() {
    await expect(this.page.locator('div.css-5prxxc').first()).toBeVisible();
  }

   async validarSugestaoTimeVisivel(nomeTime: string) {
    await expect(
    this.page.locator('section[role="dialog"]').filter({ hasText: 'Sugestões' }).getByText(nomeTime, { exact: true })).toBeVisible();
}
  async clicarNaSugestaoTime(nomeTime: string) {
  await this.page.locator('#popover-body-custom-popover').last().getByText(nomeTime, { exact: true }).click();

  await expect(
    this.page.locator(`p[title="${nomeTime}"]`).first()
  ).toBeVisible();
}

  async validarQueTodasAsPartidasContemOTime(nomeTime: string) {
    
    const cards = this.page.locator('div.css-5prxxc');
    const total = await cards.count();

    expect(total).toBeGreaterThan(0);

    for (let i = 0; i < total; i++) {

      const card = cards.nth(i);

      const titulos = await card.locator('p[title]').evaluateAll(elements =>
        elements.map(el => el.getAttribute('title') || '')
      );

      const nomesDosTimes = titulos.slice(1);

      expect(nomesDosTimes).toContain(nomeTime);
    }
  }
  async preencherFiltroCampeonato(nomeCampeonato: string) {
  const filtroCampeonato = this.page.locator('#filter-championship');

  await expect(filtroCampeonato).toBeVisible();
  await filtroCampeonato.fill(nomeCampeonato);
}

async clicarNaSugestaoCampeonato(nomeCampeonato: string) {
  const sugestaoCampeonato = this.page
    .locator('section[role="dialog"]')
    .filter({ hasText: 'Campeonatos atuais' })
    .getByText(nomeCampeonato, { exact: true });

  await expect(sugestaoCampeonato).toBeVisible();
  await sugestaoCampeonato.click();

  await expect(
    this.page.locator(`p[title="${nomeCampeonato}"]`).first()
  ).toBeVisible();
}


async validarQueTodasAsPartidasContemOCampeonato(nomeCampeonato: string) {
  const cards = this.page.locator('div.css-5prxxc');
  const total = await cards.count();

  expect(total).toBeGreaterThan(0);

  for (let i = 0; i < total; i++) {
    const card = cards.nth(i);

    const campeonato = await card.locator('p[title]').first().getAttribute('title');

    expect(campeonato).toBe(nomeCampeonato);
  }
}

async abrirFiltroData() {
    const filtroData = this.page.locator('.chakra-input__group');
    await expect(filtroData).toBeVisible();
    await filtroData.click();

    await expect(this.page.locator('.rdp-caption_label').first()).toBeVisible();
  }

  async navegarAteMesEAnoDesejado(mesAnoDesejado: string) {
    const tituloCalendario = this.page.locator('.rdp-caption_label').first();
    const botaoMesAnterior = this.page.locator('button[aria-label="Go to previous month"]');
    const botaoMesSeguinte = this.page.locator('button[aria-label="Go to next month"]');

    const mapaMeses: Record<string, number> = {
      janeiro: 1,
      fevereiro: 2,
      março: 3,
      marco: 3,
      abril: 4,
      maio: 5,
      junho: 6,
      julho: 7,
      agosto: 8,
      setembro: 9,
      outubro: 10,
      novembro: 11,
      dezembro: 12,
    };

    for (let i = 0; i < 24; i++) {
      const mesAnoAtual = (await tituloCalendario.textContent())?.trim()?.toLowerCase();

      if (!mesAnoAtual) {
        throw new Error('Não foi possível ler o mês/ano do calendário.');
      }

      if (mesAnoAtual === mesAnoDesejado.toLowerCase()) {
        return;
      }

      const [mesAtual, anoAtualTexto] = mesAnoAtual.split(' ');
      const [mesDesejado, anoDesejadoTexto] = mesAnoDesejado.toLowerCase().split(' ');

      const valorAtual = Number(anoAtualTexto) * 12 + mapaMeses[mesAtual];
      const valorDesejado = Number(anoDesejadoTexto) * 12 + mapaMeses[mesDesejado];

      if (valorAtual > valorDesejado) {
        await botaoMesAnterior.click();
      } else {
        await botaoMesSeguinte.click();
      }

      await expect(tituloCalendario).not.toHaveText(mesAnoAtual, { timeout: 5000 });
    }

    throw new Error(`Não foi possível chegar em ${mesAnoDesejado} no calendário.`);
  }

  async clicarNoDia(dia: string) {
  const diaLocator = this.page.locator('button.rdp-day', {
    has: this.page.locator('span[aria-hidden="true"]', {
      hasText: new RegExp(`^${dia}$`)
    })
  });

  await expect(diaLocator.first()).toBeVisible({ timeout: 10000 });
  await diaLocator.first().click();
}

  async preencherFiltroDataRange(
  mesAnoInicial: string,
  diaInicial: string,
  mesAnoFinal: string,
  diaFinal: string
) {
  await this.abrirFiltroData();

  await this.navegarAteMesEAnoDesejado(mesAnoInicial);
  await this.clicarNoDia(diaInicial);

  await this.navegarAteMesEAnoDesejado(mesAnoFinal);
  await this.clicarNoDia(diaFinal);
}

  async clicarNoBotaoPesquisar() {
    await this.page.waitForTimeout(2000);
    await this.page.locator('.css-n0tora').click();
    await this.page.waitForTimeout(3000);
  }

  async preencherFiltroStreaming(valor: string) {
  const campo = this.page.locator('#filter-streaming');

  await expect(campo).toBeVisible();
  await campo.fill(valor);

  await expect(campo).toHaveValue(valor);
}

async validarFiltroStreamingMantido(valor: string) {
  await expect(this.page.locator('#filter-streaming')).toHaveValue(valor);
}

  async clickNoCardDaPartida() {
  expect(this.page.locator('div.css-5prxxc').first()).toBeVisible({ timeout: 10000 });
  await this.page.locator('div.css-5prxxc').first().click();
  }
  async validarDataDaPartidaNoModal(dataEsperada: string) {
  const dataPartida = this.page
    .locator('header.chakra-modal__header div.css-8g8ihq p')
    .nth(1);

  await expect(dataPartida).toHaveText(dataEsperada);
}

async mudarParaMenuLista(){
  await this.page.getByAltText('lista').click();
  await expect(
  this.page.getByRole('button', { name: 'Favoritar Partida' }).first()
).toBeVisible();

await expect(
  this.page.getByRole('button', { name: 'Adicionar ao calendário' }).first()
).toBeVisible();
}
  

async favoritarPartidaPelaLista() {
  await this.page.getByRole('button', { name: 'Favoritar Partida' }).first().click();

}
async adicionarPartidaAoCalendarioPelaLista() {
  await this.page.getByRole('button', { name: 'Adicionar ao calendário' }).first().click();
}

async ValidarMensagemSemresultadosPartidas() {
  await expect(this.page.getByText('Sem resultados de busca para partidas ao vivo, seleção de melhores partidas, próximas partidas e partidas finalizadas.')).toBeVisible();
  
}
async PressionarEnterNoCampoDeFiltro() {
  await this.page.locator('#filter-team').press('Enter');

}
async validarDadosDaPartidaNoModal(
  dataEsperada: string,
  ligaEsperada: string,
  timeEsperado: string
) {
  const cabecalhoModal = this.page.locator('header.chakra-modal__header');

  await expect(cabecalhoModal).toBeVisible();
  await expect(cabecalhoModal.locator('p').nth(1)).toHaveText(dataEsperada);
  await expect(cabecalhoModal.getByText(ligaEsperada, { exact: true })).toBeVisible();
  await expect(cabecalhoModal.locator(`[title="${timeEsperado}"]`).first()).toBeVisible();
}

async clicarOnblur(){
  await this.page.mouse.click(0, 0);
}

async validarDadosDaPartidaVisiveis(
  dataVisivel: boolean,
  ligaVisivel: boolean,
  timeVisivel: boolean
) {
  const cabecalhoModal = this.page.locator('header.chakra-modal__header');

  await expect(cabecalhoModal).toBeVisible();

  const data = cabecalhoModal.locator('p').nth(1);
  const liga = cabecalhoModal.locator('p').filter({ hasText: /.+/ }).nth(2);
  const time = cabecalhoModal.locator('[title]').first();

  if (dataVisivel) {
    await expect(data).toBeVisible();
  } else {
    await expect(data).toBeHidden();
  }

  if (ligaVisivel) {
    await expect(liga).toBeVisible();
  } else {
    await expect(liga).toBeHidden();
  }

  if (timeVisivel) {
    await expect(time).toBeVisible();
  } else {
    await expect(time).toBeHidden();
  }
}


async clicarNoHeader(){
  await this.page.mouse.click(0, 0);
}
 async validarPartidaFavoritada(visible: boolean) {
  const partida = this.page.locator('div.css-5prxxc').first();

  if (visible === true) {
    await expect(partida).toBeVisible();
  }

  if (visible === false) {
    await expect(partida).toBeHidden();
  }
}
}