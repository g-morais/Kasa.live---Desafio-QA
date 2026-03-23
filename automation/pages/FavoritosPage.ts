import { expect, Page } from "@playwright/test";
import { BasePage } from './BasePage';

export class FavoritosPage extends BasePage {

    async abrirPaginaFavoritos() {
        await this.page.goto('favoritos');
    }
    async abriPaginaFavoritosPeloMenu(){
        await this.page.getByRole('link', { name: 'Favoritos' }).click();
        
    }
    async validarPaginaCarregada() {
        await expect(this.page.locator('h2', { hasText: 'Partidas favoritas' })).toBeVisible();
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
async mudarParaMenuListaNosFavoritos(){
  await this.page.getByAltText('lista').click();
  await expect(
  this.page.getByRole('button', { name: 'Favoritar Partida' }).first()
).toBeVisible();

await expect(
  this.page.getByRole('button', { name: 'Adicionar ao calendário' }).first()
).toBeVisible();
}

async clicarNoBotaoDosFavoritos() {
  await this.page.getByRole('button', { name: 'Favoritar Partida' }).first().click();  
}

async mudarParaMenuGradeNosFavoritos(){
 await this.page.getByAltText('grid').click();
}

async ativarFiltroFavoritos() {
  const toggle = this.page.locator('[data-cy="switch-favorites"] input');

  if (!(await toggle.isChecked())) {
    await this.page.locator('[data-cy="switch-favorites"]').click();
  }

  await expect(toggle).toBeChecked();
}

async desativarFiltroFavoritos() {
  const toggle = this.page.locator('[data-cy="switch-favorites"] input');

  if (await toggle.isChecked()) {
    await this.page.locator('[data-cy="switch-favorites"]').click();
  }

  await expect(toggle).not.toBeChecked();
}
async validarMensagemSemResultados() {
  await expect(
    this.page.getByText(
      'Sem resultados de busca para partidas ao vivo, seleção de melhores partidas, próximas partidas e partidas finalizadas.'
    )
  ).toBeVisible();
}

}