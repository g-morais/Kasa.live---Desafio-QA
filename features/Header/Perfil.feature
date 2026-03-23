Funcionalidade: Perfil
  Como usuário do sistema
  Quero ter acesso ao perfil
  Para modificar meu nome ou foto de usuário, deslogar do sistema, excluir a conta ou conectar ao Google Calendar

  Cenário: Conectar google calendar
    Dado que o usuário está com o modal de perfil aberto
    E a opção "Conectar ao google calendar" está desativada
    Quando ele clica no toggle "Conectar ao google calendar"
    E realiza a autenticação com a conta google
    Então o sistema deve conectar o google calendar ao calendário da kasa.live no perfil do usuário

  Cenário: Manter o Google Calendar desconectado ao não concluir a autenticação
    Dado que o usuário foi redirecionado para a autenticação do Google
    Quando ele fecha a janela de autenticação ou cancela o processo antes de conceder permissão
    Então o sistema não deve vincular o Google Calendar ao perfil do usuário
    E o toggle "Conectar ao google calendar" deve permanecer desativado
  Cenário: Acessar o perfil ao clicar na foto do usuário após o login

    Dado que o usuário realizou login no sistema com o e-mail "guilherme@email.com"
    E está visualizando a tela inicial autenticada
    Quando ele clica na foto de perfil do usuário no canto superior da tela
    Então o sistema deve exibir o modal de perfil

  Cenário: Exibir os elementos principais do modal de perfil
    Dado que o usuário está com o modal de perfil aberto
    Quando o modal é exibido
    Então o sistema deve exibir a imagem do usuário
    E deve exibir um ícone de lápis clicável dentro da imagem do usuário
    E deve exibir o nome do usuário "Guilherme Willam"
    E deve exibir o e-mail do usuário "guilherme@email.com"
    E deve exibir o botão "Editar perfil"
    E deve exibir o botão "Excluir conta"
    E deve exibir o toggle "Conectar ao google calendar"
    E deve exibir o botão "Sair"
    E deve exibir o botão "Fechar perfil"

  Cenário: Fechar o modal de perfil ao clicar no botão "Fechar perfil"
    Dado que o usuário está com o modal de perfil aberto
    Quando ele clica no botão "Fechar perfil"
    Então o modal de perfil deve ser fechado
    E o usuário deve continuar autenticado no sistema

  Cenário: Abrir o seletor de arquivos ao clicar no ícone de lápis da imagem do usuário
    Dado que o usuário está com o modal de perfil aberto
    Quando ele clica no ícone de lápis dentro da imagem do usuário
    Então o sistema deve abrir o Windows Explorer para seleção de arquivo
    E deve permitir a escolha de uma nova foto de usuário

  Cenário: Alterar a foto do usuário ao selecionar uma nova imagem
    Dado que o usuário está com o modal de perfil aberto
    E clicou no ícone de lápis da imagem do usuário
    Quando ele seleciona o arquivo "foto-perfil.png" no Windows Explorer
    Então o sistema deve atualizar a foto de perfil do usuário
    E a nova imagem deve ser exibida no modal de perfil

  Cenário: Habilitar a edição do nome ao clicar no botão "Editar perfil"
    Dado que o usuário está com o modal de perfil aberto
    E o nome atual exibido é "Guilherme Willam"
    Quando ele clica no botão "Editar perfil"
    Então o sistema deve habilitar a edição do nome do usuário

  Cenário: Alterar o nome do usuário ao editar o perfil
    Dado que o usuário está com o modal de perfil aberto
    E clicou no botão "Editar perfil"
    Quando ele apaga o nome "Guilherme Willam"
    E digita o nome "Guilherme QA"
    E confirma a edição do perfil
    Então o sistema deve atualizar o nome do usuário para "Guilherme QA"
    E o novo nome deve ser exibido no modal de perfil

  Cenário: Exibir o modal de confirmação ao clicar em "Excluir conta"
    Dado que o usuário está com o modal de perfil aberto
    Quando ele clica no botão "Excluir conta"
    Então o sistema deve exibir um modal de confirmação de exclusão
    E o modal deve exibir a mensagem "Deseja excluir sua conta?"
    E deve exibir a mensagem "Você tem certeza que deseja excluir sua conta? Esta ação é irreversível e você perderá todos os dados salvos nela."
    E deve exibir a opção "Excluir conta"
    E deve exibir a opção "Voltar"

  Cenário: Excluir a conta ao confirmar a exclusão
    Dado que o usuário está com o modal de confirmação de exclusão aberto
    Quando ele clica na opção "Excluir conta"
    Então a conta do usuário deve ser excluída
    E o sistema deve exibir uma mensagem de sucesso de conta excluída

  Cenário: Fechar o modal de exclusão ao clicar em "Voltar"
    Dado que o usuário está com o modal de confirmação de exclusão aberto
    Quando ele clica na opção "Voltar"
    Então o modal de exclusão de conta deve ser fechado
    E o modal de perfil deve continuar aberto

  Cenário: Deslogar do sistema ao clicar no botão "Sair"
    Dado que o usuário está com o modal de perfil aberto
    E está autenticado no sistema
    Quando ele clica no botão "Sair"
    Então o usuário deve ser deslogado do sistema
    E o sistema deve redirecioná-lo para a tela de login

  