import { expect, Page } from "@playwright/test";
import { BasePage } from './BasePage';

export class LoginPage extends BasePage {

 async realizarLoginComSucesso(email: string, senha: string) {
 await this.page.goto('/');
 await expect(this.page.getByRole('button', { name: 'Entrar' })).toBeVisible();
 await this.page.getByRole('button', { name: 'Entrar' }).click();
 await expect(this.page.locator('h2', { hasText: 'Entrar' })).toBeVisible();
 await expect(this.page.getByLabel('E-mail')).toBeVisible();
 await expect(this.page.getByLabel('Senha')).toBeVisible();
 await this.page.getByLabel('E-mail').fill(email);
 await this.page.getByLabel('Senha').fill(senha);
 await this.page.locator('button[type="submit"]').click();
 await this.page.waitForLoadState('networkidle');
 
 }

 async validarSeLoginFoiRealizadoComSucesso() {
    await expect(this.page.getByRole('img', { name: 'avatar' })).toBeVisible();
 }

 async validarSeSenhaIncorreta() {
    await expect(this.page.locator('.Toastify__toast--error')).toBeVisible();
 }


}