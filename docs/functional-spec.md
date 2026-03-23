# Functional Specification

Este documento descreve o comportamento esperado das principais funcionalidades do sistema Kasa.live.
As regras descritas aqui foram utilizadas como base para criação dos cenários de teste (BDD) e automação.

---

## 1. Header

O header está presente na tela de "Partidas" e permite ao usuário filtrar jogos, acessar notificações e visualizar informações do perfil.

O header contém:

- Logo da Kasa.live
- Filtro de Time
- Filtro de Campeonato
- Filtro de Data
- Filtro de Streaming
- Botão de busca
- Ícone de notificações
- Foto de perfil do usuário

---

### 1.1 Logo da Kasa.live

- Ao clicar no logo da Kasa.live o sistema deve redirecionar o usuário para a tela inicial.
- Todos os filtros devem ser limpos ao retornar para a tela inicial.

---

### 1.2 Filtro de Time

- Ao clicar no campo "Time", deve ser exibida uma caixa de sugestões abaixo do campo.
- A caixa deve apresentar resultados relacionados ao texto digitado.
- Ao selecionar um time, o sistema deve exibir apenas partidas do time selecionado.

---

### 1.3 Filtro de Campeonato

- Ao clicar no campo "Campeonato", deve ser exibida uma caixa de sugestões.
- A lista deve apresentar resultados aproximados ao texto digitado.
- Ao selecionar um campeonato, o sistema deve exibir apenas partidas do campeonato selecionado.

---

### 1.4 Filtro de Data

- Ao clicar no campo "Data", deve ser exibido um datepicker por intervalo.
- O usuário deve selecionar uma data inicial e uma data final.
- O sistema deve exibir apenas partidas dentro do intervalo selecionado.

---

### 1.5 Filtro de Streaming

- O filtro de streaming deve permitir selecionar o canal de transmissão.
- O sistema deve exibir apenas partidas transmitidas pelo canal selecionado.

---

### 1.6 Botão de busca

- Ao clicar no botão de busca, o sistema deve aplicar todos os filtros preenchidos.
- O sistema deve exibir apenas partidas compatíveis com os filtros.
- Caso nenhum filtro seja preenchido, o sistema deve exibir todas as partidas.
- Caso não existam resultados, deve ser exibida mensagem informando que não há partidas.

---

## 2. Notificações

O ícone de notificações está localizado no header.

Ao clicar no ícone de sino, o sistema deve exibir a caixa de notificações.

### 2.1 Usuário não autenticado

- Deve ser exibido o título "Notificações".
- Deve ser exibida mensagem solicitando login ou cadastro.
- Deve existir botão "Entrar".
- Deve existir botão "Criar conta".

### 2.2 Usuário autenticado

- Deve exibir notificações relacionadas às partidas favoritas.
- Deve exibir notificações de jogos ao vivo de partidas ou times favoritados.
- Deve exibir notificações de jogos do dia de partida ou times favoritados.
- Deve exibir notificações de jogos assim que forem finalizados de partidas ou times favoritados.

### 2.3 Usuário autenticado sem notificações

- Deve exibir o título "Notificações".
- Deve exibir a mensagem informando que não há notificações.

### 2.4 Fechamento da caixa de notificações

- Ao clicar fora da caixa, ela deve ser fechada.
- Ao clicar dentro da caixa, ela deve permanecer aberta.

---

---

## 3. Partidas

A tela de "Partidas" permite ao usuário visualizar os jogos disponíveis no sistema, navegar entre páginas, alterar o modo de visualização e acessar os detalhes de cada partida.

A tela de partidas é composta por:

- Menu "Partidas finalizadas"
- Ícone de visualização em grade
- Ícone de visualização em lista
- Cards das partidas
- Navegação entre páginas

---

### 3.1 Estrutura da tela de partidas

- A tela deve exibir o menu "Partidas finalizadas".
- Deve existir ícone para visualização em grade.
- Deve existir ícone para visualização em lista.
- Devem ser exibidos os cards das partidas retornadas.
- Deve existir navegação de páginas ao final da tela.
- A navegação deve conter:
  - Botão para página anterior "<"
  - Botões numerados de páginas
  - Botão para próxima página ">"

---

### 3.2 Menu "Partidas finalizadas"

- Ao acessar o menu "Partidas finalizadas", o sistema deve exibir apenas partidas que já foram encerradas.
- Não devem ser exibidas partidas futuras.
- Não devem ser exibidas partidas ao vivo.

---

### 3.3 Visualização em grade

- Ao clicar no ícone de visualização em grade, o ícone deve ficar destacado.
- A tela deve alterar para visualização em grade.
- Na visualização em grade, vários cards devem ser exibidos na mesma linha.
- As linhas devem conter múltiplos cards de partidas.
- Os cards devem ser exibidos em sequência nas linhas seguintes.

---

### 3.4 Visualização em lista

- Ao clicar no ícone de visualização em lista, o ícone deve ficar destacado.
- A tela deve alterar para visualização em lista.
- Na visualização em lista, deve ser exibido apenas um card por linha.

#### 3.4.1 Elementos exibidos na visualização em lista

- Na visualização em lista, o card deve exibir:
  - Botão de adicionar aos favoritos
  - Botão de adicionar ao calendário
  - Informações da partida
  - Campeonato
  - Horário
  - Times participantes
  - Placar, quando disponível

---

### 3.5 Abertura dos detalhes da partida

- Deve ser possível clicar no card da partida.
- Ao clicar no card, o sistema deve abrir um modal com os detalhes da partida.
- O modal deve exibir:
  - Data da partida
  - Campeonato
  - Times participantes
  - Placar da partida
  - Status da partida
  - Melhores momentos, quando disponíveis

---

### 3.6 Exibição dos melhores momentos

- Caso a partida possua melhores momentos, o modal deve exibir o player de vídeo.
- O player deve utilizar vídeo do YouTube.
- O vídeo deve iniciar somente quando o usuário clicar no player.
- Caso não existam melhores momentos, o player não deve ser exibido.

---

### 3.7 Navegação entre páginas

- A navegação deve estar localizada ao final da tela.
- O botão "<" deve navegar para a página anterior.
- O botão ">" deve navegar para a próxima página.
- Os números devem navegar para a página correspondente ao número clicado.
- A página atual deve estar destacada.
- Ao trocar de página, o sistema deve atualizar a lista de partidas exibidas.

---

## 4. Favoritos

A tela de "Favoritos" permite ao usuário acompanhar partidas, times e canais previamente adicionados como favoritos.

A tela de favoritos contém:

- Título "Partidas favoritas"
- Filtro "Times favoritos"
- Filtro "Canais favoritos"
- Toggle "Partidas favoritas"
- Ícone de visualização em lista
- Ícone de visualização em grade
- Navegação entre páginas

---

### 4.1 Estrutura da tela de favoritos

- A tela deve exibir o título "Partidas favoritas".
- Deve existir o filtro "Times favoritos".
- Deve existir o filtro "Canais favoritos".
- Deve existir o toggle "Partidas favoritas".
- Deve existir ícone de visualização em lista.
- Deve existir ícone de visualização em grade.
- Devem ser exibidos os cards das partidas favoritas.
- Deve existir navegação entre páginas ao final da tela.
- A navegação deve conter:
  - Botão "<"
  - Botões numéricos de página
  - Botão ">"

---

### 4.2 Filtro de times favoritos

- O filtro "Times favoritos" deve exibir os times previamente favoritados.
- Deve existir botão "+" para adicionar novos times aos favoritos.

#### 4.2.1 Nenhum time favoritado

- Caso nenhum time tenha sido favoritado, deve ser exibido o texto:
  - "Atualmente você não favoritou times"
- Deve existir botão "Favoritar".
- Ao clicar em "Favoritar", deve ser exibido:
  - Campo "Pesquise"
  - Lista de times disponíveis
  - Checkbox ao lado de cada time

#### 4.2.2 Pesquisa de time

- Ao clicar no campo "Pesquise", o usuário deve poder digitar o nome do time.
- A lista deve exibir resultados aproximados ao texto digitado.
- Apenas os times compatíveis com a busca devem ser exibidos.

#### 4.2.3 Seleção de time

- Ao marcar o checkbox de um time, o item deve ser marcado como favorito.
- O checkbox deve mudar de estado para indicar que foi selecionado.
- Ao clicar novamente, o time deve ser removido dos favoritos.

#### 4.2.4 Exibição das partidas

- Ao favoritar um time, as partidas desse time devem ser exibidas no bloco de partidas favoritas.
- Apenas partidas relacionadas aos times favoritados devem ser exibidas.

---

### 4.3 Filtro de canais favoritos

- O filtro "Canais favoritos" deve funcionar da mesma forma que o filtro de times.
- Deve exibir os canais previamente favoritados.
- Deve existir botão "+" para adicionar novos canais.

#### 4.3.1 Nenhum canal favoritado

- Caso nenhum canal tenha sido favoritado, deve ser exibido o texto informando que não há canais favoritados.
- Deve existir botão para favoritar canais.
- Ao clicar, deve ser exibido campo de pesquisa e lista de canais.

#### 4.3.2 Pesquisa de canal

- Deve ser possível pesquisar pelo nome do canal.
- A lista deve exibir resultados aproximados ao texto digitado.

#### 4.3.3 Seleção de canal

- Ao selecionar um canal, ele deve ser adicionado aos favoritos.
- Ao remover a seleção, o canal deve ser removido dos favoritos.

#### 4.3.4 Exibição das partidas

- Ao favoritar um canal, devem ser exibidas as partidas transmitidas por esse canal.
- Apenas partidas dos canais favoritados devem ser exibidas.

---

### 4.4 Toggle "Partidas favoritas"

- Ao marcar o toggle "Partidas favoritas", devem ser exibidas apenas partidas que foram marcadas manualmente como favoritas.
- As partidas exibidas devem ser independentes dos filtros de times e canais.

#### 4.4.1 Toggle desmarcado

- Ao desmarcar o toggle, as partidas adicionadas manualmente aos favoritos não devem ser exibidas.
- Devem ser exibidas apenas partidas filtradas por times e canais favoritos.

---

### 4.5 Visualização em grade

- Ao clicar no ícone de grade, o ícone deve ficar destacado.
- A tela deve exibir vários cards na mesma linha.
- Os cards devem ser exibidos em múltiplas linhas.

---

### 4.6 Visualização em lista

- Ao clicar no ícone de lista, o ícone deve ficar destacado.
- A tela deve exibir um card por linha.

#### 4.6.1 Elementos exibidos na lista

- Na visualização em lista, o card deve exibir:
  - Botão adicionar aos favoritos
  - Botão adicionar ao calendário
  - Campeonato
  - Horário
  - Times
  - Placar, quando disponível

---

### 4.7 Detalhes da partida

- Deve ser possível clicar no card da partida.
- Ao clicar, deve ser aberto um modal com os detalhes.

O modal deve exibir:

- Data da partida
- Campeonato
- Times participantes
- Placar
- Status da partida
- Melhores momentos, quando disponíveis

#### 4.7.1 Melhores momentos

- Caso existam melhores momentos, deve ser exibido player do YouTube.
- O vídeo deve iniciar apenas ao clicar.

---

### 4.8 Navegação entre páginas

- A navegação deve estar no final da tela.
- O botão "<" deve ir para página anterior.
- O botão ">" deve ir para próxima página.
- Os números devem navegar para a página correspondente.
- A página atual deve estar destacada.
- Ao mudar de página, a lista deve ser atualizada.

---

## 5. Melhores momentos

A tela de "Melhores momentos" permite ao usuário visualizar os vídeos de resumo das partidas finalizadas, podendo filtrar por times, campeonatos e partidas favoritas.

A tela de melhores momentos contém:

- Título "Melhores momentos das partidas finalizadas"
- Bloco de exibição dos melhores momentos
- Filtro "Time"
- Filtro "Campeonatos"
- Toggle "Partidas favoritas"
- Botão "Limpar"

---

### 5.1 Estrutura da tela

- Deve ser exibido o título "Melhores momentos das partidas finalizadas".
- Deve existir o bloco onde os melhores momentos serão exibidos.
- Deve existir o filtro "Time".
- Deve existir o filtro "Campeonatos".
- Deve existir o toggle "Partidas favoritas".
- Deve existir o botão "Limpar".

---

### 5.2 Filtro de times

- O filtro de times deve iniciar colapsado.
- Ao clicar no filtro, ele deve ser expandido.

#### 5.2.1 Pesquisa de time

- Com o filtro expandido, deve existir o campo "Pesquisar".
- Ao digitar no campo, a busca deve ser realizada automaticamente.
- Devem ser exibidos resultados aproximados ao texto digitado.

#### 5.2.2 Seleção de times

- Deve ser possível marcar e desmarcar checkboxes de times.
- Ao marcar um time, devem ser exibidos os melhores momentos das partidas desse time.
- Ao desmarcar, os melhores momentos desse time devem ser ocultados.
- Deve ser possível selecionar mais de um time ao mesmo tempo.

---

### 5.3 Filtro de campeonatos

- O filtro de campeonatos deve funcionar da mesma forma que o filtro de times.
- O filtro deve iniciar colapsado.
- Ao clicar, deve ser expandido.

#### 5.3.1 Pesquisa de campeonato

- Deve existir campo "Pesquisar".
- A busca deve ser feita automaticamente ao digitar.
- Devem ser exibidos resultados aproximados.

#### 5.3.2 Seleção de campeonatos

- Deve ser possível marcar e desmarcar checkboxes.
- Ao marcar, devem ser exibidos os melhores momentos das partidas do campeonato selecionado.
- Ao desmarcar, os melhores momentos devem ser ocultados.
- Deve ser possível selecionar mais de um campeonato.

---

### 5.4 Toggle "Partidas favoritas"

- Ao marcar o toggle "Partidas favoritas", devem ser exibidos apenas os melhores momentos das partidas favoritas.
- As partidas favoritas são aquelas marcadas com o ícone de favorito.
- Ao desmarcar o toggle, os melhores momentos das partidas favoritas não devem ser exibidos.

---

### 5.5 Botão "Limpar"

- Ao clicar no botão "Limpar", todos os filtros devem ser removidos.
- Devem ser limpos:
  - Filtro de times
  - Filtro de campeonatos
  - Toggle de partidas favoritas

- Após limpar, devem ser exibidos todos os melhores momentos disponíveis.

---

### 5.6 Reprodução dos melhores momentos

- Cada item do bloco deve ser exibido em formato de card.
- Ao clicar no card, deve ser aberto o player de vídeo.
- O player deve utilizar vídeo do YouTube.
- O vídeo deve iniciar apenas após o clique do usuário.

---

## 6. Calendário

A tela de "Calendário" permite ao usuário visualizar partidas favoritas, partidas adicionadas ao calendário e partidas filtradas por times ou campeonatos, em uma visualização semanal.

A tela contém:

- Calendário mensal reduzido
- Calendário principal semanal
- Filtro de times
- Filtro de campeonatos
- Toggle "Partidas favoritas"

---

### 6.1 Calendário mensal reduzido

- O calendário menor deve ser exibido no lado esquerdo da tela.
- Deve exibir a visão mensal.
- Deve exibir o mês atual por extenso.
- Deve exibir o ano atual ao lado do mês.
- Ao navegar, o mês e o ano devem refletir o período exibido.

#### 6.1.1 Navegação do calendário mensal

- Deve existir botão "<" para navegar para o mês anterior.
- Deve existir botão ">" para navegar para o próximo mês.

#### 6.1.2 Dia atual

- O dia atual deve estar destacado em verde.

#### 6.1.3 Seleção de dia

- Ao selecionar um dia no calendário menor, o calendário principal deve navegar para a semana correspondente.
- A visão do calendário principal deve iniciar na semana do dia selecionado.

---

### 6.2 Calendário principal semanal

- O calendário principal deve exibir a visão semanal.
- Deve existir botão "Hoje".
- Deve existir botão "<" para navegar para a semana anterior.
- Deve existir botão ">" para navegar para a próxima semana.
- Deve ser exibido o mês e ano no formato "Mês de Ano".
- O mês exibido deve refletir a semana atual do calendário.

#### 6.2.1 Botão "Hoje"

- Ao clicar em "Hoje", o calendário deve voltar para a semana atual.

#### 6.2.2 Exibição das partidas

- Devem ser exibidas no calendário principal:
  - Partidas favoritadas
  - Partidas adicionadas ao calendário
  - Partidas filtradas por times
  - Partidas filtradas por campeonatos

#### 6.2.3 Nenhuma partida encontrada

- Caso não existam partidas para os filtros selecionados, deve ser exibido o texto:
  - "Nada por aqui, Sem informações das partidas, para esses filtros/datas"

#### 6.2.4 Exibição do card da partida

- O card deve ser exibido no dia correspondente.
- O card deve ser exibido no horário correspondente.
- O card deve exibir:
  - Campeonato
  - Times participantes
  - Escudos dos times
  - Horário da partida

#### 6.2.5 Ações no card da partida

- Ao clicar no card, devem ser exibidas as opções:
  - Favoritar / Desfavoritar
  - Remover do calendário
  - Compartilhar

- Favoritar deve adicionar a partida aos favoritos.
- Desfavoritar deve remover dos favoritos.
- Remover deve remover a partida do calendário.
- Compartilhar deve permitir compartilhar a partida nas redes sociais.

---

### 6.3 Filtro de times

- O filtro de times deve estar abaixo do calendário mensal.
- O filtro deve iniciar colapsado.
- Ao clicar, deve ser expandido.

#### 6.3.1 Estrutura do filtro

- Deve existir campo "Pesquisar".
- Deve existir lista de times.
- A lista deve conter:
  - Times favoritos
  - Demais times

- Cada item deve conter:
  - Escudo
  - Nome
  - Checkbox

#### 6.3.2 Seleção de times

- Ao marcar um time, suas partidas devem ser exibidas no calendário.
- Deve ser possível marcar vários times.
- Ao desmarcar, as partidas devem ser ocultadas.

#### 6.3.3 Contador de selecionados

- Deve ser exibido o texto:
  - "X selecionados"

- Deve existir botão "Limpar".
- Ao clicar em limpar, todos os times devem ser desmarcados.

---

### 6.4 Filtro de campeonatos

- O filtro de campeonatos deve funcionar da mesma forma que o filtro de times.
- O filtro deve iniciar colapsado.
- Ao clicar, deve ser expandido.

#### 6.4.1 Estrutura do filtro

- Deve existir campo "Pesquisar".
- Deve existir lista de campeonatos.
- Cada item deve conter:
  - Nome
  - Checkbox

- O filtro de campeonatos não deve possuir divisão de favoritos.

#### 6.4.2 Seleção de campeonatos

- Ao marcar um campeonato, suas partidas devem ser exibidas no calendário.
- Deve ser possível selecionar vários campeonatos.
- Ao desmarcar, as partidas devem ser ocultadas.

#### 6.4.3 Contador de selecionados

- Deve ser exibido "X selecionados".
- Deve existir botão "Limpar".
- Ao limpar, todos devem ser desmarcados.

---

### 6.5 Toggle "Partidas favoritas"

- Ao marcar o toggle, devem ser exibidas apenas partidas favoritadas.
- Ao desmarcar, as partidas favoritadas devem ser ocultadas.

---

### 6.6 Adicionar ao calendário

- Ao marcar "Adicionar ao calendário" na tela de partidas, a partida deve aparecer no calendário.
- Ao marcar "Adicionar ao calendário" na tela de favoritos, a partida deve aparecer no calendário.
- Ao remover do calendário, a partida deve desaparecer do calendário principal.

---

## 7. Perfil

A tela de "Perfil" permite ao usuário visualizar e editar suas informações, alterar a foto, modificar o nome, conectar ao Google Calendar, sair do sistema ou excluir a conta.

O perfil pode ser acessado após o login, clicando na foto do usuário no header.

A tela de perfil contém:

- Imagem do usuário
- Ícone de editar imagem
- Nome do usuário
- Email do usuário
- Botão "Editar perfil"
- Botão "Excluir conta"
- Toggle "Conectar ao Google Calendar"
- Botão "Sair"
- Botão "Fechar perfil"

---

### 7.1 Abertura do perfil

- O perfil deve ser aberto ao clicar na foto do usuário.
- O perfil deve ser exibido em formato de modal.

---

### 7.2 Fechamento do perfil

- Deve existir botão "Fechar perfil".
- Ao clicar, o modal deve ser fechado.

---

### 7.3 Alteração da foto do usuário

- A imagem do usuário deve possuir ícone de lápis clicável.
- Ao clicar no ícone, deve ser aberto o explorador de arquivos do sistema.
- O usuário deve poder selecionar uma nova imagem.
- Após selecionar, a foto deve ser atualizada.

---

### 7.4 Editar perfil

- Ao clicar em "Editar perfil", deve ser possível modificar o nome do usuário.
- O campo de nome deve permitir edição.
- Após salvar, o novo nome deve ser exibido no perfil.

---

### 7.5 Excluir conta

- Ao clicar em "Excluir conta", deve ser exibido modal de confirmação.

O modal deve exibir a mensagem:

"Deseja excluir sua conta?

Você tem certeza que deseja excluir sua conta? Esta ação é irreversível e você perderá todos os dados salvos nela."

#### 7.5.1 Confirmar exclusão

- Ao clicar em "Excluir conta", a conta deve ser removida.
- Deve ser exibida mensagem de sucesso.

#### 7.5.2 Cancelar exclusão

- Ao clicar em "Voltar", o modal deve ser fechado.
- A conta não deve ser excluída.

---

### 7.6 Sair do sistema

- Ao clicar no botão "Sair", o usuário deve ser deslogado.
- O sistema deve retornar para a tela inicial.

---

### 7.7 Conectar ao Google Calendar

- Deve existir toggle "Conectar ao Google Calendar".
- Ao ativar o toggle, o usuário deve ser redirecionado para login do Google.
- Após login, deve ser solicitada permissão.
- Após conceder permissão, o calendário deve ser conectado.
- As partidas adicionadas ao calendário devem ser sincronizadas com o Google Calendar.