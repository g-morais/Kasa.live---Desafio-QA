Funcionalidade: Filtros de partidas no header
  Como usuário do sistema
  Quero utilizar os filtros do header
  Para encontrar as partidas desejadas

  Cenário: Redirecionar para a tela inicial ao clicar no logo da Kasa.live
    Dado que o usuário está na tela de "Partidas" com filtros preenchidos
    Quando ele clica no logo da Kasa.live
    Então o sistema deve redirecioná-lo para a tela inicial
    E todos os filtros devem ser limpos

  Cenário: Exibir sugestões ao digitar no filtro de Time
    Dado que o usuário está na tela de "Partidas" com o header visível
    Quando ele clica no campo de filtro "Time"
    E digita o nome "Barcelona"
    Então o sistema deve exibir uma caixa de sugestões abaixo do campo
    E a caixa deve apresentar resultados relacionados ao texto digitado "Barcelona"

  Cenário: Filtrar partidas ao selecionar um time na caixa de sugestões
    Dado que o usuário está na tela de "Partidas" com o header visível
    E digitou o time "Santa Cruz" no filtro "Time"
    E a caixa de sugestões está visível
    Quando ele seleciona o time "Santa Cruz" na lista de sugestões
    Então o sistema deve exibir na tela apenas partidas do time "Santa Cruz"

  Cenário: Exibir sugestões ao digitar no filtro de Campeonato
    Dado que o usuário está na tela de "Partidas" com o header visível
    Quando ele clica no campo de filtro "Campeonato"
    E digita o nome do campeonato "Brasileirão"
    Então o sistema deve exibir uma caixa de sugestões abaixo do campo
    E a caixa deve apresentar resultados aproximados ao texto digitado
    E deve exibir as opções "Brasileirão Série A", "Brasileirão Série B" e "Brasileirão Série C"

  Cenário: Filtrar partidas ao selecionar um campeonato na caixa de sugestões
    Dado que o usuário está na tela de "Partidas" com o header visível
    E digitou o campeonato "Brasileirão Série A" no filtro "Campeonato"
    E a caixa de sugestões está visível
    Quando ele seleciona o campeonato "Brasileirão Série A" na lista de sugestões
    Então o sistema deve exibir na tela apenas partidas do campeonato "Brasileirão Série A"

  Cenário: Exibir datepicker por range ao clicar no filtro Data
    Dado que o usuário está na tela de "Partidas" com o header visível
    Quando ele clica no filtro "Data"
    Então o sistema deve exibir um calendário do tipo datepicker por range
    E o usuário deve poder selecionar uma data de início
    E o usuário deve poder selecionar uma data de fim

  Cenário: Filtrar partidas usando Time, Campeonato, Data e Streaming
    Dado que o usuário está na tela de "Partidas" com o header visível
    E preencheu o filtro "Time" com "Real Madrid"
    E preencheu o filtro "Campeonato" com "La Liga"
    E selecionou no filtro "Data" o intervalo de "01/06/2024" até "30/06/2024"
    E preencheu o filtro "Streaming" com "ESPN"
    Quando ele clica no botão de busca
    Então o sistema deve exibir apenas partidas do time "Real Madrid"
    E as partidas devem pertencer ao campeonato "La Liga"
    E as partidas devem estar dentro do intervalo selecionado
    E as partidas devem ser transmitidas pela "ESPN"

  Cenário: Buscar sem preencher filtros
    Dado que o usuário está na tela de "Partidas" com o header visível
    E não preencheu nenhum filtro
    Quando ele clica no botão de busca
    Então o sistema deve exibir todas as partidas disponíveis

  Cenário: Buscar partidas com filtros que não possuem resultado
    Dado que o usuário está na tela de "Partidas" com o header visível
    E preencheu o filtro "Time" com "TimeInexistente123"
    Quando ele clica no botão de busca
    Então o sistema deve exibir a mensagem "Sem resultados de busca para partidas ao vivo, seleção de melhores partidas, próximas partidas e partidas finalizadas."