Funcionalidade: Partidas
  Como um usuário do sistema
  Quero visualizar as partidas finalizadas
  Para ver sua data, placar, times e campeonato

  Cenário: Exibir os elementos principais da tela de Partidas
    Dado que o usuário está na tela de "Partidas" 
    Quando a tela é carregada completamente
    Então o sistema deve exibir o menu "Partidas Finalizadas"
    E deve exibir o ícone de visualização em grade
    E deve exibir o ícone de visualização em lista
    E deve exibir os cards das partidas finalizadas
    E deve exibir a navegação de paginação com os controles "<", ">", e números das páginas

  Cenário: Exibir apenas partidas encerradas no menu "Partidas Finalizadas"
    Dado que o usuário está na tela de "Partidas" 
    Quando ele visualiza os cards exibidos no menu "Partidas Finalizadas"
    Então o sistema deve exibir apenas partidas com status de encerradas
    E não deve exibir partidas ao vivo
    E não deve exibir partidas futuras

  Cenário: Alterar a visualização para grade ao clicar no ícone de grade
    Dado que o usuário está na tela de "Partidas" 
    E a visualização atual não está em grade
    Quando ele clica no ícone de visualização em grade
    Então o ícone de visualização em grade deve ficar preto
    E a tela deve exibir mais de um card de partida na mesma linha
    E os demais cards devem continuar sendo exibidos em linhas subsequentes no formato de grade

  Cenário: Manter a visualização em grade após atualizar a página
    Dado que o usuário está na tela de "Partidas" 
    E ele selecionou a visualização em grade
    Quando a página é atualizada
    Então o sistema deve exibir a tela no formato de grade
    E o ícone de visualização em grade deve permanecer destacado em preto

  Cenário: Alterar a visualização para lista ao clicar no ícone de lista
    Dado que o usuário está na tela de "Partidas" 
    E a visualização atual está em grade
    Quando ele clica no ícone de visualização em lista
    Então o ícone de visualização em lista deve ficar preto
    E a tela deve exibir apenas um card de partida por linha

  Cenário: Exibir ações de favorito e calendário no card ao usar a visualização em lista
    Dado que o usuário está na tela de "Partidas" 
    E ele selecionou a visualização em lista
    Quando os cards das partidas são exibidos
    Então cada card deve exibir o ícone "Adicionar aos favoritos"
    E cada card deve exibir o ícone "Adicionar ao calendário"

  Cenário: Exibir modal com detalhes ao clicar em um card de partida
    Dado que o usuário está na tela de "Partidas" 
    E existe pelo menos um card de partida visível
    Quando ele clica em um card de partida
    Então o sistema deve exibir um modal de detalhes da partida
    E o modal deve exibir a data da partida
    E o modal deve exibir o campeonato da partida
    E o modal deve exibir os times que se enfrentaram
    E o modal deve exibir o placar da partida

  Cenário: Exibir a seção de melhores momentos no modal quando a partida possuir vídeo
    Dado que o usuário está na tela de "Partidas" 
    E existe um card de partida com melhores momentos disponíveis
    Quando ele clica no card dessa partida
    Então o sistema deve exibir um modal de detalhes da partida
    E o modal deve exibir a seção de melhores momentos
    E o modal deve exibir um player do YouTube para reprodução do vídeo

  Cenário: Reproduzir o vídeo de melhores momentos ao clicar no player do YouTube
    Dado que o usuário está na tela de "Partidas" 
    E existe um card de partida com melhores momentos disponíveis
    E o modal de detalhes da partida está aberto
    E o player do YouTube está visível
    Quando ele clica no botão de reprodução do player
    Então o vídeo de melhores momentos deve iniciar a reprodução

  Cenário: Não exibir player de melhores momentos quando a partida não possuir vídeo
    Dado que o usuário está na tela de "Partidas" 
    E existe um card de partida sem melhores momentos disponíveis
    Quando ele clica no card dessa partida
    Então o sistema deve exibir um modal de detalhes da partida
    E o modal não deve exibir player do YouTube
    E deve exibir a mensagem "Nada por aqui Ainda não temos os melhores momentos da partida"

  Cenário: Navegar para a próxima página ao clicar na seta ">"
    Dado que o usuário está na tela de "Partidas" 
    E a paginação está visível
    E o usuário não está na última página
    Quando ele clica na seta ">"
    Então o sistema deve navegar para a próxima página de partidas
    E a lista de cards exibida deve ser atualizada conforme a nova página

  Cenário: Navegar para a página anterior ao clicar na seta "<"
    Dado que o usuário está na tela de "Partidas" 
    E a paginação está visível
    E o usuário está em uma página posterior à primeira
    Quando ele clica na seta "<"
    Então o sistema deve navegar para a página anterior de partidas
    E a lista de cards exibida deve ser atualizada conforme a nova página

  Cenário: Navegar para uma página específica ao clicar em seu número
    Dado que o usuário está na tela de "Partidas" 
    E a paginação está visível
    Quando ele clica no número de página "2"
    Então o sistema deve navegar para a página "2"
    E a lista de cards exibida deve ser atualizada conforme a página selecionada
    E o número da página "2" deve ficar destacado como página atual
