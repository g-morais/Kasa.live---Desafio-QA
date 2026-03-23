Funcionalidade: Calendário
  Como usuário do sistema
  Quero ver todas as partidas favoritas e adicionadas ao calendário
  Para acompanhar partidas futuras, partidas finalizadas e resultados

  Cenário: Exibir mês e ano atuais no calendário menor ao abrir a tela
    Dado que o usuário está na tela de "Calendário"
    Quando a tela é carregada no dia 18/03/2026
    Então o calendário menor deve exibir o mês "Março"
    E deve exibir o ano "2026"

  Cenário: Navegar para o mês anterior no calendário menor
    Dado que o usuário está na tela de "Calendário"
    E o calendário menor exibe o mês "Março" e o ano "2026"
    Quando ele clica na seta "<" do calendário menor
    Então o calendário menor deve exibir o mês "Fevereiro"
    E deve exibir o ano "2026"

  Cenário: Navegar para o mês seguinte no calendário menor
    Dado que o usuário está na tela de "Calendário"
    E o calendário menor exibe o mês "Março" e o ano "2026"
    Quando ele clica na seta ">" do calendário menor
    Então o calendário menor deve exibir o mês "Abril"
    E deve exibir o ano "2026"

  Cenário: Destacar o dia atual em verde no calendário menor
    Dado que o usuário está na tela de "Calendário"
    E a data atual do sistema é "18/03/2026"
    Quando o calendário menor é exibido
    Então o dia "18" deve estar destacado em verde

  Cenário: Navegar para a semana do dia selecionado no calendário menor
    Dado que o usuário está na tela de "Calendário"
    E o calendário menor exibe o mês "Março" e o ano "2026"
    Quando ele clica no dia "22" do calendário menor
    Então o calendário principal deve navegar para a semana que contém o dia "22/03/2026"
    E o intervalo semanal exibido deve conter o dia "Domingo, 22 de Março de 2026"

  Cenário: Voltar para a semana atual ao clicar no botão "Hoje"
    Dado que o usuário está na tela de "Calendário"
    E o calendário principal está exibindo a semana do dia "06/04/2026"
    Quando ele clica no botão "Hoje"
    Então o calendário principal deve navegar para a semana do dia atual "18/03/2026"

  Cenário: Navegar para a próxima semana no calendário principal
    Dado que o usuário está na tela de "Calendário"
    E o calendário principal está exibindo a semana de "16/03/2026" até "22/03/2026"
    Quando ele clica na seta ">" do calendário principal
    Então o calendário principal deve exibir a semana de "23/03/2026" até "29/03/2026"
    E deve continuar exibindo o texto "Março de 2026"

  Cenário: Atualizar o mês e ano do calendário principal ao avançar para Abril
    Dado que o usuário está na tela de "Calendário"
    E o calendário principal está exibindo a semana de "30/03/2026" até "05/04/2026"
    Quando ele clica na seta ">" do calendário principal
    Então o calendário principal deve exibir a semana de "06/04/2026" até "12/04/2026"
    E deve exibir o texto "Abril de 2026"

  Cenário: Exibir partida favoritada manualmente no calendário principal
    Dado que o usuário está na tela de "Calendário"
    E a partida "Barcelona x Real Madrid" do campeonato "La Liga" no dia "20/03/2026" às "17:30" foi marcada com o ícone "Adicionar aos favoritos"
    Quando o calendário principal exibe a semana de "16/03/2026" até "22/03/2026"
    Então deve ser exibido um card da partida "Barcelona x Real Madrid" no dia "20/03/2026"
    E o card deve estar posicionado na faixa de horário "17:30"

  Cenário: Exibir partidas de um time favoritado na tela de Favoritos
    Dado que o usuário está na tela de "Calendário"
    E o time "Sport Recife" foi favoritado na tela de "Favoritos"
    E existe a partida "Sport Recife x Náutico" pelo campeonato "Campeonato Pernambucano" no dia "25/03/2026" às "19:00"
    Quando o calendário principal exibe a semana de "23/03/2026" até "29/03/2026"
    Então deve ser exibido um card da partida "Sport Recife x Náutico" no dia "25/03/2026"
    E o card deve exibir o horário "19:00"

  Cenário: Exibir a mensagem de vazio quando não houver partidas para os filtros e datas selecionados
    Dado que o usuário está na tela de "Calendário"
    E o calendário principal está exibindo a semana de "01/01/2025" até "07/01/2025"
    E não existem partidas para os filtros e datas selecionados
    Quando a visão semanal é carregada
    Então o sistema deve exibir o texto "Nada por aqui, Sem informações das partidas, para esses filtros/datas"

  Cenário: Exibir o card da partida na coluna do dia e linha do horário corretos
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "Brasil x Argentina" no dia "18/03/2026" às "21:00"
    Quando o calendário principal exibe a semana de "16/03/2026" até "22/03/2026"
    Então o card da partida deve ser exibido na coluna de "Quarta-feira, 18/03/2026"
    E o card da partida deve ser exibido na linha do horário "21:00"

  Cenário: Exibir campeonato, times, escudos e horário no card da partida
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "Flamengo x Palmeiras" pelo campeonato "Brasileirão Série A" no dia "19/03/2026" às "20:30"
    Quando o card da partida é exibido no calendário principal
    Então o card deve exibir o texto "Brasileirão Série A"
    E deve exibir o escudo do time "Flamengo"
    E deve exibir o escudo do time "Palmeiras"
    E deve exibir o nome "Flamengo"
    E deve exibir o nome "Palmeiras"
    E deve exibir o horário "20:30"

  Cenário: Exibir as opções de ação ao clicar em uma partida não favoritada e adicionada ao calendário
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "Barcelona x PSG" no dia "21/03/2026" às "16:00"
    E a partida não está favoritada
    E a partida foi adicionada ao calendário
    Quando ele clica no card da partida "Barcelona x PSG"
    Então o sistema deve exibir a opção "Favoritar"
    E deve exibir a opção "Remover"
    E deve exibir a opção "Compartilhar"

  Cenário: Exibir a opção "Desfavoritar" ao clicar em uma partida já favoritada
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "Chelsea x Arsenal" no dia "22/03/2026" às "15:00"
    E a partida já está favoritada
    Quando ele clica no card da partida "Chelsea x Arsenal"
    Então o sistema deve exibir a opção "Desfavoritar"
    E deve exibir a opção "Compartilhar"

  Cenário: Adicionar uma partida aos favoritos pela ação do card
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "Milan x Inter" no dia "24/03/2026" às "18:00"
    E a partida não está favoritada
    Quando ele clica no card da partida "Milan x Inter"
    E clica na opção "Favoritar"
    Então a partida "Milan x Inter" deve ser marcada como favorita

  Cenário: Remover uma partida dos favoritos pela ação do card
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "Liverpool x Manchester City" no dia "26/03/2026" às "17:00"
    E a partida está favoritada
    Quando ele clica no card da partida "Liverpool x Manchester City"
    E clica na opção "Desfavoritar"
    Então a partida "Liverpool x Manchester City" deve deixar de estar favoritada

  Cenário: Remover uma partida do calendário pela ação do card
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "PSG x Lyon" no dia "27/03/2026" às "14:00"
    E a partida foi adicionada ao calendário
    Quando ele clica no card da partida "PSG x Lyon"
    E clica na opção "Remover"
    Então a partida "PSG x Lyon" deve deixar de ser exibida no calendário principal

  Cenário: Exibir o filtro "Times" colapsado ao carregar a tela
    Dado que o usuário está na tela de "Calendário"
    Quando a tela é carregada
    Então o filtro "Times" deve estar colapsado

  Cenário: Expandir o filtro "Times" ao clicar no cabeçalho do filtro
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Times" está colapsado
    Quando ele clica no filtro "Times"
    Então o filtro "Times" deve ser expandido
    E deve exibir o campo "Pesquisar"
    E deve exibir o bloco de times

  Cenário: Exibir a divisão de favoritos e demais times no filtro "Times"
    Dado que o usuário está na tela de "Calendário"
    E o time "Sport Recife" foi favoritado na tela de "Favoritos"
    Quando ele clica no filtro "Times"
    Então o bloco de times deve exibir a seção de favoritos
    E a seção de favoritos deve conter o time "Sport Recife"
    E o bloco deve exibir também a seção dos demais times

  Cenário: Exibir escudo, nome e checkbox para cada time no filtro "Times"
    Dado que o usuário está na tela de "Calendário"
    Quando ele clica no filtro "Times"
    Então o item do time "Santa Cruz" deve exibir o escudo do time
    E o item do time "Santa Cruz" deve exibir o nome "Santa Cruz"
    E o item do time "Santa Cruz" deve exibir um checkbox

  Cenário: Pesquisar times por texto aproximado no filtro "Times"
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Times" está expandido
    Quando ele clica no campo "Pesquisar" do filtro "Times"
    E digita "Sant"
    Então o sistema deve exibir resultados aproximados ao texto "Sant"
    E deve exibir o time "Santa Cruz"

  Cenário: Exibir partidas de um time ao marcar seu checkbox no filtro "Times"
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Times" está expandido
    E existe a partida "Santa Cruz x Sport Recife" no dia "28/03/2026" às "16:00"
    Quando ele marca o checkbox do time "Santa Cruz"
    Então o calendário principal deve exibir a partida "Santa Cruz x Sport Recife"

  Cenário: Exibir partidas de múltiplos times ao marcar mais de um checkbox
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Times" está expandido
    E existe a partida "Sport Recife x Náutico" no dia "25/03/2026" às "19:00"
    E existe a partida "Santa Cruz x Central" no dia "26/03/2026" às "20:00"
    Quando ele marca o checkbox do time "Sport Recife"
    E marca o checkbox do time "Santa Cruz"
    Então o calendário principal deve exibir a partida "Sport Recife x Náutico"
    E deve exibir a partida "Santa Cruz x Central"

  Cenário: Exibir contador de times selecionados no filtro "Times"
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Times" está expandido
    Quando ele marca o checkbox do time "Sport Recife"
    E marca o checkbox do time "Santa Cruz"
    Então o sistema deve exibir o contador "2 selecionados"
    E deve exibir o label "Limpar"

  Cenário: Limpar os times selecionados no filtro "Times"
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Times" está expandido
    E o time "Sport Recife" está marcado
    E o time "Santa Cruz" está marcado
    Quando ele clica no label "Limpar" do filtro "Times"
    Então o checkbox do time "Sport Recife" deve ser desmarcado
    E o checkbox do time "Santa Cruz" deve ser desmarcado
    E o contador de selecionados não deve mais ser exibido

  Cenário: Exibir o filtro "Campeonatos" colapsado ao carregar a tela
    Dado que o usuário está na tela de "Calendário"
    Quando a tela é carregada
    Então o filtro "Campeonatos" deve estar colapsado

  Cenário: Expandir o filtro "Campeonatos" ao clicar no cabeçalho do filtro
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Campeonatos" está colapsado
    Quando ele clica no filtro "Campeonatos"
    Então o filtro "Campeonatos" deve ser expandido
    E deve exibir o campo "Pesquisar"
    E deve exibir o bloco de campeonatos

  Cenário: Não exibir divisão de favoritos no filtro "Campeonatos"
    Dado que o usuário está na tela de "Calendário"
    Quando ele clica no filtro "Campeonatos"
    Então o bloco de campeonatos não deve exibir seção de favoritos

  Cenário: Pesquisar campeonatos por texto aproximado
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Campeonatos" está expandido
    Quando ele clica no campo "Pesquisar" do filtro "Campeonatos"
    E digita "Brasil"
    Então o sistema deve exibir resultados aproximados ao texto "Brasil"
    E deve exibir o campeonato "Brasileirão Série A"

  Cenário: Exibir partidas ao marcar um campeonato no filtro "Campeonatos"
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Campeonatos" está expandido
    E existe a partida "Flamengo x Palmeiras" pelo campeonato "Brasileirão Série A" no dia "19/03/2026" às "20:30"
    Quando ele marca o checkbox do campeonato "Brasileirão Série A"
    Então o calendário principal deve exibir a partida "Flamengo x Palmeiras"

  Cenário: Exibir partidas de múltiplos campeonatos ao marcar mais de um checkbox
    Dado que o usuário está na tela de "Calendário"
    E o filtro "Campeonatos" está expandido
    E existe a partida "Flamengo x Palmeiras" pelo campeonato "Brasileirão Série A"
    E existe a partida "Barcelona x Real Madrid" pelo campeonato "La Liga"
    Quando ele marca o checkbox do campeonato "Brasileirão Série A"
    E marca o checkbox do campeonato "La Liga"
    Então o calendário principal deve exibir a partida "Flamengo x Palmeiras"
    E deve exibir a partida "Barcelona x Real Madrid"

  Cenário: Exibir apenas partidas favoritas ao ativar o toggle "Partidas favoritas"
    Dado que o usuário está na tela de "Calendário"
    E existe a partida "Real Madrid x Milan" marcada com o ícone "Adicionar aos favoritos"
    E existe a partida "PSG x Lyon" que não está marcada como favorita
    Quando ele clica no toggle "Partidas favoritas"
    Então o calendário principal deve exibir a partida "Real Madrid x Milan"
    E não deve exibir a partida "PSG x Lyon"

  Cenário: Ocultar partidas favoritas ao desativar o toggle "Partidas favoritas"
    Dado que o usuário está na tela de "Calendário"
    E o toggle "Partidas favoritas" está ativado
    E o calendário principal exibe a partida "Real Madrid x Milan"
    Quando ele clica novamente no toggle "Partidas favoritas"
    Então a partida "Real Madrid x Milan" não deve mais ser exibida por esse filtro

  Cenário: Exibir partidas adicionadas ao calendário pela tela de Partidas
    Dado que o usuário está na tela de "Calendário"
    E a partida "Brasil x Uruguai" no dia "29/03/2026" às "21:30" foi marcada com a opção "Adicionar ao calendário" na tela de "Partidas"
    Quando o calendário principal exibe a semana de "23/03/2026" até "29/03/2026"
    Então a partida "Brasil x Uruguai" deve ser exibida no calendário principal
    E o card deve estar na coluna do dia "29/03/2026"
    E o card deve estar na linha do horário "21:30"

  Cenário: Exibir partidas adicionadas ao calendário pela tela de Favoritos
    Dado que o usuário está na tela de "Calendário"
    E a partida "PSG x Lyon" no dia "27/03/2026" às "14:00" foi marcada com a opção "Adicionar ao calendário" na tela de "Favoritos"
    Quando o calendário principal exibe a semana de "23/03/2026" até "29/03/2026"
    Então a partida "PSG x Lyon" deve ser exibida no calendário principal
    E o card deve estar na coluna do dia "27/03/2026"
    E o card deve estar na linha do horário "14:00"