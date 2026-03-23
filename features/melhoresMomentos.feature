Funcionalidade: Melhores momentos
  Como usuário do sistema
  Quero ver os melhores momentos das partidas
  Para conseguir ver o resumo das partidas desejadas

  Cenário: Exibir os elementos principais da tela de Melhores momentos
    Dado que o usuário está na tela de "Melhores momentos"
    Quando a tela é carregada completamente
    Então o sistema deve exibir o título "Melhores momentos das partidas finalizadas"
    E deve exibir o bloco de melhores momentos
    E deve exibir o filtro "Time"
    E deve exibir o filtro "Campeonatos"
    E deve exibir o toggle "Partidas favoritas"
    E deve exibir o label button "Limpar"

  Cenário: Exibir o filtro "Time" colapsado ao carregar a tela
    Dado que o usuário está na tela de "Melhores momentos"
    Quando a tela é carregada completamente
    Então o filtro "Time" deve ser exibido no estado colapsado

  Cenário: Expandir o filtro "Time" ao clicar no filtro
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Time" está colapsado
    Quando ele clica no filtro "Time"
    Então o sistema deve expandir o filtro "Time"
    E deve exibir o campo "Pesquisar"
    E deve exibir a lista de times com checkbox

  Cenário: Pesquisar times por conteúdo aproximado no filtro "Time"
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Time" está expandido
    Quando ele clica no campo "Pesquisar" do filtro "Time"
    E digita "Barce"
    Então o sistema deve iniciar a busca automaticamente
    E deve exibir resultados aproximados ao texto "Barce"

  Cenário: Exibir melhores momentos ao marcar um time no filtro "Time"
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Time" está expandido
    E o time "Barcelona" está visível na lista
    Quando ele marca o checkbox do time "Barcelona"
    Então o sistema deve exibir no bloco de melhores momentos apenas conteúdos relacionados ao time "Barcelona"

  Cenário: Ocultar melhores momentos ao desmarcar um time no filtro "Time"
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Time" está expandido
    E o time "Barcelona" está marcado
    E o bloco de melhores momentos exibe conteúdos relacionados ao time "Barcelona"
    Quando ele desmarca o checkbox do time "Barcelona"
    Então o sistema deve ocultar do bloco os melhores momentos relacionados ao time "Barcelona"

  Cenário: Exibir melhores momentos de múltiplos times ao marcar mais de um checkbox
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Time" está expandido
    Quando ele marca o checkbox do time "Barcelona"
    E marca o checkbox do time "Real Madrid"
    Então o sistema deve exibir conteúdos do time "Barcelona"
    E deve exibir conteúdos do time "Real Madrid"

  Cenário: Exibir o filtro "Campeonatos" colapsado ao carregar a tela
    Dado que o usuário está na tela de "Melhores momentos"
    Quando a tela é carregada completamente
    Então o filtro "Campeonatos" deve ser exibido no estado colapsado

  Cenário: Expandir o filtro "Campeonatos" ao clicar no filtro
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Campeonatos" está colapsado
    Quando ele clica no filtro "Campeonatos"
    Então o sistema deve expandir o filtro "Campeonatos"
    E deve exibir o campo "Pesquisar"
    E deve exibir a lista de campeonatos com checkbox

  Cenário: Pesquisar campeonatos por conteúdo aproximado no filtro "Campeonatos"
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Campeonatos" está expandido
    Quando ele clica no campo "Pesquisar" do filtro "Campeonatos"
    E digita "Brasile"
    Então o sistema deve iniciar a busca automaticamente
    E deve exibir resultados aproximados ao texto "Brasile"

  Cenário: Exibir melhores momentos ao marcar um campeonato no filtro "Campeonatos"
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Campeonatos" está expandido
    E o campeonato "Brasileirão Série A" está visível na lista
    Quando ele marca o checkbox do campeonato "Brasileirão Série A"
    Então o sistema deve exibir no bloco de melhores momentos apenas conteúdos do campeonato "Brasileirão Série A"

  Cenário: Ocultar melhores momentos ao desmarcar um campeonato no filtro "Campeonatos"
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Campeonatos" está expandido
    E o campeonato "Brasileirão Série A" está marcado
    Quando ele desmarca o checkbox do campeonato "Brasileirão Série A"
    Então o sistema deve ocultar do bloco os conteúdos desse campeonato

  Cenário: Exibir melhores momentos de múltiplos campeonatos ao marcar mais de um checkbox
    Dado que o usuário está na tela de "Melhores momentos"
    E o filtro "Campeonatos" está expandido
    Quando ele marca o checkbox do campeonato "Brasileirão Série A"
    E marca o checkbox do campeonato "Copa do Brasil"
    Então o sistema deve exibir conteúdos de ambos os campeonatos

  Cenário: Exibir apenas melhores momentos de partidas favoritas ao ativar o toggle
    Dado que o usuário está na tela de "Melhores momentos"
    E a partida "Santa Cruz X Sport club recife" foi favoritada
    E a partida "Santa Cruz X Sport club recife" possui melhores momentos
    Quando ele ativa o toggle "Partidas favoritas"
    Então o sistema deve exibir os melhores momentos da "Santa Cruz X Sport club recife"

  Cenário: Ocultar melhores momentos de partidas favoritas ao desativar o toggle
    Dado que o usuário está na tela de "Melhores momentos"
    E o toggle "Partidas favoritas" está ativado
    Quando ele desativa o toggle "Partidas favoritas"
    Então os melhores momentos das partidas favoritadas devem ser removidos

  Cenário: Limpar filtros ao clicar em "Limpar"
    Dado que o usuário está na tela de "Melhores momentos"
    E existe filtro de time aplicado
    E existe filtro de campeonato aplicado
    E o toggle "Partidas favoritas" está ativado
    Quando ele clica no botão "Limpar"
    Então todos os filtros devem ser removidos
    E o toggle deve ser desativado
    E o bloco deve exibir os melhores momentos sem filtro

  Cenário: Abrir player ao clicar em um card de melhores momentos
    Dado que o usuário está na tela de "Melhores momentos"
    E existe pelo menos um card visível
    Quando ele clica em um card de melhores momentos
    Então o sistema deve abrir o player do YouTube
    E o vídeo deve iniciar a reprodução