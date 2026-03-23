Funcionalidade: Notificações no header
  Como usuário do sistema
  Quero acessar as notificações pelo header
  Para acompanhar atualizações relacionadas às partidas

  Cenário: Exibir caixa de notificações ao clicar no sino
    Dado que o usuário está na tela de "Partidas" com o header visível
    Quando ele clica no ícone de "Sino"
    Então o sistema deve exibir a caixa de notificações

  Cenário: Exibir mensagem para usuário não autenticado ao abrir notificações
    Dado que o usuário está na tela de "Partidas" com o header visível
    E não está logado no sistema
    Quando ele clica no ícone de "Sino"
    Então o sistema deve exibir o título "Notificações"
    E deve exibir o texto "Favorite suas partidas e acompanhe cada detalhe em Kasa.live. Para continuar recebendo as notificações das partidas é necessário fazer o login ou cadastrar-se em nosso site."
    E deve exibir o botão "Entrar"
    E deve exibir o botão "Criar conta"

  Cenário: Exibir notificações para usuário logado com partidas favoritas
    Dado que o usuário está na tela de "Partidas" com o header visível
    E está logado no sistema
    E possui partidas marcadas como favoritas
    Quando ele clica no ícone de "Sino"
    Então o sistema deve exibir notificações relacionadas às partidas favoritas
    E deve exibir notificações de jogos ao vivo
    E deve exibir notificações de jogos do dia
    E deve exibir notificações de jogos finalizados

  Cenário: Exibir mensagem quando usuário logado não possui notificações
    Dado que o usuário está na tela de "Partidas" com o header visível
    E está logado no sistema
    E não possui partidas favoritas
    Quando ele clica no ícone de "Sino"
    Então o sistema deve exibir o título "Notificações"
    E deve exibir a mensagem "Você não tem notificações no momento."

  Cenário: Fechar caixa de notificações ao clicar fora da área
    Dado que o usuário está na tela de "Partidas" com o header visível
    E a caixa de notificações está aberta
    Quando o usuário clica fora da caixa de notificações
    Então a caixa de notificações deve ser fechada

  Cenário: Manter notificações abertas ao interagir dentro da caixa
    Dado que o usuário está na tela de "Partidas" com o header visível
    E a caixa de notificações está aberta
    Quando o usuário clica dentro da caixa de notificações
    Então a caixa de notificações deve permanecer aberta