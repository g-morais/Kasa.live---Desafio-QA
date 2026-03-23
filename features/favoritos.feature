Funcionalidade: Favoritos
  Como usuário do sistema
  Quero adicionar times, canais e partidas aos favoritos
  Para conseguir acompanhar com mais facilidade as partidas desejadas

  Cenário: Exibir os elementos principais da tela de Favoritos
    Dado que o usuário está na tela de "Favoritos" 
    Quando a tela é carregada completamente
    Então o sistema deve exibir o título "Partidas favoritas"
    E deve exibir o filtro "Times favoritos"
    E deve exibir o filtro "Canais favoritos"
    E deve exibir o toggle "Partidas favoritas"
    E deve exibir o ícone de visualização em lista
    E deve exibir o ícone de visualização em grade
    E deve exibir a navegação com os controles "<", ">", e números das páginas

  Cenário: Exibir mensagem de vazio no filtro "Times favoritos" quando não houver times favoritados
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário não possui nenhum time favoritado
    Quando ele visualiza o filtro "Times favoritos"
    Então o sistema deve exibir o texto "Atualmente você não favoritou times"
    E deve exibir o botão "favoritar" ao lado da mensagem

  Cenário: Exibir campo de pesquisa e lista de times ao clicar em "favoritar" sem times cadastrados
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário não possui nenhum time favoritado
    Quando ele clica no botão "favoritar" do filtro "Times favoritos"
    Então o sistema deve exibir o campo "Pesquise"
    E deve exibir o bloco de times disponíveis
    E cada item do bloco deve conter o nome do time
    E cada item do bloco deve conter um checkbox de marcação

  Cenário: Exibir botão "+" no filtro "Times favoritos" quando já houver times favoritados
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário já possui pelo menos um time favoritado
    Quando ele visualiza o filtro "Times favoritos"
    Então o sistema deve exibir os times favoritados no filtro
    E deve exibir o botão "+"

  Cenário: Pesquisar times pelo nome ao clicar no botão "+"
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário já possui pelo menos um time favoritado
    Quando ele clica no botão "+" do filtro "Times favoritos"
    E clica no campo "Pesquise"
    E digita "Santa"
    Então o sistema deve exibir resultados aproximados ao texto "Santa"
    E a lista deve exibir apenas times relacionados ao termo digitado

  Cenário: Pesquisar times pelo nome ao clicar no botão "favoritar"
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário não possui nenhum time favoritado
    Quando ele clica no botão "favoritar" do filtro "Times favoritos"
    E clica no campo "Pesquise"
    E digita "Corinthians"
    Então o sistema deve exibir resultados aproximados ao texto "Corinthians"
    E a lista deve exibir apenas times relacionados ao termo digitado

  Cenário: Alterar o estado visual do checkbox ao marcar um time como favorito
    Dado que o usuário está na tela de "Favoritos" 
    E o bloco de seleção de times está visível
    Quando ele marca o checkbox do time "Sport"
    Então o checkbox do time "Sport" deve ser transformado em um "X"

  Cenário: Remover a seleção de um time ao clicar no "X"
    Dado que o usuário está na tela de "Favoritos" 
    E o bloco de seleção de times está visível
    E o time "Sport" está marcado como favorito com o ícone "X"
    Quando ele clica no "X" do time "Sport"
    Então o item do time "Sport" deve voltar a exibir o label "Add"

  Cenário: Exibir partidas do time favoritado no bloco de partidas favoritas
    Dado que o usuário está na tela de "Favoritos" 
    E o bloco de seleção de times está visível
    Quando ele marca o checkbox do time "Barcelona"
    Então o time "Barcelona" deve ser adicionado aos favoritos
    E o bloco de partidas favoritas deve exibir partidas relacionadas ao time "Barcelona"

  Cenário: Exibir mensagem de vazio no filtro "Canais favoritos" quando não houver canais favoritados
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário não possui nenhum canal favoritado
    Quando ele visualiza o filtro "Canais favoritos"
    Então o sistema deve exibir o texto "Atualmente você não favoritou canais"
    E deve exibir o botão "favoritar" ao lado da mensagem

  Cenário: Exibir campo de pesquisa e lista de canais ao clicar em "favoritar" sem canais cadastrados
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário não possui nenhum canal favoritado
    Quando ele clica no botão "favoritar" do filtro "Canais favoritos"
    Então o sistema deve exibir o campo "Pesquise"
    E deve exibir o bloco de canais disponíveis
    E cada item do bloco deve conter o nome do canal
    E cada item do bloco deve conter um checkbox de marcação

  Cenário: Exibir botão "+" no filtro "Canais favoritos" quando já houver canais favoritados
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário já possui pelo menos um canal favoritado
    Quando ele visualiza o filtro "Canais favoritos"
    Então o sistema deve exibir os canais favoritados no filtro
    E deve exibir o botão "+"

  Cenário: Pesquisar canais pelo nome ao clicar no botão "+"
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário já possui pelo menos um canal favoritado
    Quando ele clica no botão "+" do filtro "Canais favoritos"
    E clica no campo "Pesquise"
    E digita "ESPN"
    Então o sistema deve exibir resultados aproximados ao texto "ESPN"
    E a lista deve exibir apenas canais relacionados ao termo digitado

  Cenário: Pesquisar canais pelo nome ao clicar no botão "favoritar"
    Dado que o usuário está na tela de "Favoritos" 
    E o usuário não possui nenhum canal favoritado
    Quando ele clica no botão "favoritar" do filtro "Canais favoritos"
    E clica no campo "Pesquise"
    E digita "SporTV"
    Então o sistema deve exibir resultados aproximados ao texto "SporTV"
    E a lista deve exibir apenas canais relacionados ao termo digitado

  Cenário: Alterar o estado visual do checkbox ao marcar um canal como favorito
    Dado que o usuário está na tela de "Favoritos" 
    E o bloco de seleção de canais está visível
    Quando ele marca o checkbox do canal "ESPN"
    Então o checkbox do canal "ESPN" deve ser transformado em um "X"

  Cenário: Remover a seleção de um canal ao clicar no "X"
    Dado que o usuário está na tela de "Favoritos" 
    E o bloco de seleção de canais está visível
    E o canal "ESPN" está marcado como favorito com o ícone "X"
    Quando ele clica no "X" do canal "ESPN"
    Então o item do canal "ESPN" deve voltar a exibir o label "Add"

  Cenário: Exibir partidas do canal favoritado no bloco de partidas favoritas
    Dado que o usuário está na tela de "Favoritos" 
    E o bloco de seleção de canais está visível
    Quando ele marca o checkbox do canal "ESPN"
    Então o canal "ESPN" deve ser adicionado aos favoritos
    E o bloco de partidas favoritas deve exibir partidas relacionadas ao canal "ESPN"

  Cenário: Exibir apenas partidas marcadas manualmente como favoritas ao ativar o toggle "Partidas favoritas"
    Dado que o usuário está na tela de "Favoritos" 
    E existem partidas favoritados por time
    E existem partidas favoritados por canal
    E existem partidas que tiveram o ícone "Adicionar aos favoritos" marcado
    Quando ele ativa o toggle "Partidas favoritas"
    Então o bloco de partidas favoritas deve exibir apenas as partidas que tiveram o ícone "Adicionar aos favoritos" marcado
    E o resultado exibido não deve depender dos filtros de times favoritos
    E o resultado exibido não deve depender dos filtros de canais favoritos

  Cenário: Remover da tela as partidas marcadas manualmente como favoritas ao desativar o toggle "Partidas favoritas"
    Dado que o usuário está na tela de "Favoritos" 
    E o toggle "Partidas favoritas" está ativado
    E o bloco de partidas favoritas exibe partidas que tiveram o ícone "Adicionar aos favoritos" marcado
    Quando ele desativa o toggle "Partidas favoritas"
    Então o sistema deve remover da tela apenas as partidas que tiveram o ícone "Adicionar aos favoritos" marcado
    E o resultado exibido deve continuar independente dos filtros de times favoritos
    E o resultado exibido deve continuar independente dos filtros de canais favoritos

  Cenário: Alterar a visualização para grade ao clicar no ícone de grade
    Dado que o usuário está na tela de "Favoritos" 
    E a visualização atual não está em grade
    Quando ele clica no ícone de visualização em grade
    Então o ícone de visualização em grade deve ficar preto
    E a tela deve exibir mais de um card de partida na mesma linha
    E os demais cards devem continuar sendo exibidos em linhas subsequentes no formato de grade

  Cenário: Alterar a visualização para lista ao clicar no ícone de lista
    Dado que o usuário está na tela de "Favoritos" 
    E a visualização atual está em grade
    Quando ele clica no ícone de visualização em lista
    Então o ícone de visualização em lista deve ficar preto
    E a tela deve exibir apenas um card de partida por linha

  Cenário: Exibir ações de favorito e calendário no card ao usar a visualização em lista
    Dado que o usuário está na tela de "Favoritos" 
    E ele selecionou a visualização em lista
    Quando os cards das partidas são exibidos
    Então cada card deve exibir o ícone "Adicionar aos favoritos"
    E cada card deve exibir o ícone "Adicionar ao calendário"

  Cenário: Exibir modal com detalhes ao clicar em um card de partida favorita
    Dado que o usuário está na tela de "Favoritos" 
    E existe pelo menos um card de partida visível
    Quando ele clica em um card de partida
    Então o sistema deve exibir um modal de detalhes da partida
    E o modal deve exibir a data da partida
    E o modal deve exibir o campeonato da partida
    E o modal deve exibir os times que se enfrentaram
    E o modal deve exibir o placar da partida
    E o modal deve exibir a seção de melhores momentos quando houver conteúdo disponível

