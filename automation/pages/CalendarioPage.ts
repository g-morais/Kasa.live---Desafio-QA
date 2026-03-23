import { expect, Page } from "@playwright/test";
import { BasePage } from './BasePage';

export class CalendarioPage extends BasePage {

async abrirPaginaCalendario() {
    await this.page.goto('calendario');
    await expect( this.page.locator('button', { hasText: 'Hoje' })).toBeVisible();
}
async abrirPaginaCalendarioPeloMenu() {
    await this.page.locator('[data-cy="link/calendario"]').click();
    await expect( this.page.locator('button', { hasText: 'Hoje' })).toBeVisible();

}
 obterBotaoAbrirCalendario() {
    return this.page.locator('button[aria-controls^="accordion-panel-"]').first();
  }

  obterPainelCalendario() {
    return this.page.locator('div[role="region"]:has(.rdp)').first();
  }

  obterCalendario() {
    return this.obterPainelCalendario().locator('.rdp');
  }

  obterTextoMesAtual() {
    return this.obterPainelCalendario().locator('.css-ds94jf');
  }

  obterTextoAnoAtual() {
    return this.obterPainelCalendario().locator('.css-ei84pl');
  }

  obterBotaoMesAnterior() {
    return this.obterPainelCalendario().getByRole('button', { name: /Mês anterior/i });
  }

  obterBotaoProximoMes() {
    return this.obterPainelCalendario().getByRole('button', { name: /Próximo mês/i });
  }

  async abrirCalendarioSeNecessario() {
    const botao = this.obterBotaoAbrirCalendario();

    await expect(botao).toBeVisible({ timeout: 10000 });

    const expandido = await botao.getAttribute('aria-expanded');

    if (expandido !== 'true') {
      await botao.click();
    }

    await expect(this.obterPainelCalendario()).toBeVisible({ timeout: 10000 });
    await expect(this.obterCalendario()).toBeVisible({ timeout: 10000 });
    await expect(this.obterTextoMesAtual()).toBeVisible({ timeout: 10000 });
    await expect(this.obterTextoAnoAtual()).toBeVisible({ timeout: 10000 });
  }

  normalizarMes(mes: string) {
    const meses: Record<string, string> = {
      janeiro: 'jan',
      fevereiro: 'fev',
      março: 'mar',
      marco: 'mar',
      abril: 'abr',
      maio: 'mai',
      junho: 'jun',
      julho: 'jul',
      agosto: 'ago',
      setembro: 'set',
      outubro: 'out',
      novembro: 'nov',
      dezembro: 'dez'
    };

    return meses[mes.toLowerCase()];
  }

  converterMesAnoParaNumero(mesAno: string) {
    const meses: Record<string, number> = {
      janeiro: 0,
      fevereiro: 1,
      março: 2,
      marco: 2,
      abril: 3,
      maio: 4,
      junho: 5,
      julho: 6,
      agosto: 7,
      setembro: 8,
      outubro: 9,
      novembro: 10,
      dezembro: 11
    };

    const [mes, ano] = mesAno.toLowerCase().trim().split(' ');

    return new Date(Number(ano), meses[mes], 1).getTime();
  }

  async obterMesAnoAtual() {
    const mesAtual = (await this.obterTextoMesAtual().textContent())?.trim().toLowerCase();
    const anoAtual = (await this.obterTextoAnoAtual().textContent())?.trim();

    return `${mesAtual} ${anoAtual}`;
  }

  async navegarAteMesAnoDesejado(mesAno: string) {
    const [mesDesejado, anoDesejado] = mesAno.toLowerCase().trim().split(' ');
    const mesDesejadoNormalizado = this.normalizarMes(mesDesejado);
    const alvo = this.converterMesAnoParaNumero(mesAno);

    const mesesAbreviados: Record<string, number> = {
      jan: 0,
      fev: 1,
      mar: 2,
      abr: 3,
      mai: 4,
      jun: 5,
      jul: 6,
      ago: 7,
      set: 8,
      out: 9,
      nov: 10,
      dez: 11
    };

    for (let i = 0; i < 24; i++) {
      const atualTexto = await this.obterMesAnoAtual();

      if (atualTexto === `${mesDesejadoNormalizado} ${anoDesejado}`) {
        return;
      }

      const [mesAtual, anoAtual] = atualTexto.split(' ');
      const atual = new Date(Number(anoAtual), mesesAbreviados[mesAtual], 1).getTime();

      if (atual < alvo) {
        await this.obterBotaoProximoMes().click();
      } else {
        await this.obterBotaoMesAnterior().click();
      }

      await expect(this.obterTextoMesAtual()).toBeVisible({ timeout: 10000 });
      await expect(this.obterTextoAnoAtual()).toBeVisible({ timeout: 10000 });
    }

    throw new Error(`Não foi possível navegar até ${mesAno}`);
  }

  async selecionarDiaNoCalendario(dia: string) {
    const botaoDia = this.obterCalendario()
      .locator('button.rdp-day:not(.rdp-day_outside)')
      .filter({
        has: this.page.locator('span[aria-hidden="true"]', { hasText: dia })
      })
      .first();

    await expect(botaoDia).toBeVisible({ timeout: 10000 });
    await botaoDia.click();
  }

  async preencherFiltroDataRange(mesAno: string, dia: string) {
    await this.abrirCalendarioSeNecessario();
    await this.navegarAteMesAnoDesejado(mesAno);
    await this.selecionarDiaNoCalendario(dia);
  }
  async validarMensagemSemResultados() {
  await expect(
    this.page.getByRole('heading', { name: /Nada por aqui/i })
  ).toBeVisible({ timeout: 10000 });

  await expect(
    this.page.getByText(
      'Sem informações das partidas, para esses filtros/datas',
      { exact: true }
    )
  ).toBeVisible({ timeout: 10000 });
}
async validarPartidaNoDia(timeCasa: string, timeFora: string) {

  const card = this.page.locator('div').filter({
    has: this.page.getByText(timeCasa, { exact: true })
  }).filter({
    has: this.page.getByText(timeFora, { exact: true })
  }).first();

  await expect(card).toBeVisible({ timeout: 10000 });

}
}