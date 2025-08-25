*** Settings ***
Documentation  Essa suite testa o site opensource-demo.orangehrmlive.com
Resource       Orangehrmlive_Resources.robot
Test Setup     Abrir o Navegador 
Test Teardown  Fechar o Navegador 
 
*** Test Cases ***

Cenario 01: Fazer login e acessar o dashboardo do site OrangeHRM
    [Documentation]  Esse cenario foi criado no intuito de garantir que campos 
    ...              como Username, password e o botão Login estão funcionando corretamente    
    [Tags]           Login_OrangeHRM
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Admin" 
    E após adicionar o usuário no campo Password adicionar a senha "admin123"
    E em seguida clicar no botão Login 
    Após efetuar o login deverá ser apresentado o nome dashboard
    
Cenario 02: Adicionar um usuario e senhar incorretas. 
    [Documentation]  Nesse cenario foi explorado a possibidade de acesso sem credenciais 
    ...              com usuario e senha invalida.  
    [Tags]           Login_Invalido
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Ademir" 
    E após adicionar o usuário no campo Password adicionar a senha "ademir123" 
    E em seguida clicar no botão Login 
    Será apresentado uma mensagem de credencial inválida "Invalid credentials"

Cenario 03: Adicionar um Usuario validado mas com senha invalida.     
    [Documentation]  Nesse cenario foi explorado a possibidade de acesso 
    ...              com usuario valido mas a senha invalida.  
    [Tags]           Login_SenhaInvalido
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Admin" 
    E após adicionar o usuário no campo Password adicionar a senha "ademir123" 
    E em seguida clicar no botão Login 
    Será apresentado uma mensagem de credencial inválida "Invalid credentials"
Cenario 04: Adicionar um Usuario invalido com a senha valida. 
    [Documentation]  Agora nesse cenario foi explorado a possibidade de acesso 
    ...              com usuario invalido e a senha valida.  
    [Tags]           Login_UsuarioInvalido
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Ademir" 
    E após adicionar o usuário no campo Password adicionar a senha "admin123" 
    E em seguida clicar no botão Login 
    Será apresentado uma mensagem de credencial inválida "Invalid credentials"

Cenario 05: Acessar o site OrangeHRM e selecionar a opção Admin para visualizar o seu titulo e conferir se esta correto
    [Documentation]   Nesse teste iremos garantir que o titulo da tela Admin 
    ...               esta escrito corretamente. 
    [Tags]            Titulo_Pagina
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Admin" 
    E após adicionar o usuário no campo Password adicionar a senha "admin123"
    E em seguida clicar no botão Login 
    Após efetuar o login e se deparar com o Dashboard vamos clicar na opção "Admin"

    
Cenário 06: Acessar a aba Admin e adicionar uma usuario
    [Documentation]   Esse cenario foi desenvolvido no intuito de testar a possibilidade
    ...               de adicionar um novo Usuario. 
    [Tags]            Add_Novo_Usuario 
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Admin" 
    E após adicionar o usuário no campo Password adicionar a senha "admin123"
    E em seguida clicar no botão Login 
    Após efetuar o login e se deparar com o Dashboard vamos clicar na opção "Admin"
    E clicar no botão + Add 
    Em seguida será necessário informar os dados do usuário, como função, status, nome do funcionário, nome de usuário e senha 
    E após preencher todos os dados necessários, devemos clicar em Salvar para adicionar o usuario. 

Cenário 07: Acessar a aba Admin e editar o usuário da lista. 
    [Documentation]  O intuito desse cenário é editar um usuário disponível na lista de Registros.
    [Tags]           Lista_Admin 
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Admin" 
    E após adicionar o usuário no campo Password adicionar a senha "admin123"
    E em seguida clicar no botão Login 
    Após efetuar o login e se deparar com o Dashboard vamos clicar na opção "Admin"
    Deverá ser apresentada a lista de Registros ao clicar no lápis, será possível editar o usuário selecionado
    Será apresentada a seguinte opção para alteração função do usuário, Status, Nome do funcionário, Nome de usuário e Alterar a senha 
    Ao selecionar Sim para alterar a senha será apresentado novos campos como Senha e Confirma sua senha 
    E assim que alterar a senha vamos clicar no botão Salvar. 

Cenário 08: Acessar a aba Admin e excluir um usuário 
    [Documentation]  O cenário foi criado para realizar a ação de não excluir um usuário da lista de Registros 
    [Tags]           Excluir_da_Lista
    Acessar o site do OrangeHRM  
    Ao visualizar o campo Username adicionar o usuário "Admin" 
    E após adicionar o usuário no campo Password adicionar a senha "admin123"
    E em seguida clicar no botão Login 
    Após efetuar o login e se deparar com o Dashboard vamos clicar na opção "Admin"
    Deverá ser apresentada a lista de Resgistros ao clicar na lixeira, retornará uma mensagem de confirmação com as opções Não, Cancelar e Sem, Excluir
    Ao selecionar Não, cancelar deverá retornar para a lista de registros sem excluir aquele usuário selecionado.
 
Cenário 09: Acessar a aba Admin e excluir um usuário 
    [Documentation]  O cenário foi criado para realizar a ação de não excluir um usuário da lista de Registros. 
    [Tags]           Excluir_da_Lista
    Acessar o site do OrangeHRM 
    Ao visualizar o campo Username adicionar o usuário "Admin" 
    E após adicionar o usuário no campo Password adicionar a senha "admin123"
    E em seguida clicar no botão Login 
    Após efetuar o login e se deparar com o Dashboard vamos clicar na opção "Admin"
    Deverá ser apresentada a lista de Resgistros ao clicar na lixeira, retornará uma mensagem de confirmação com as opções Não, Cancelar e Sem, Excluir
    Ao selecionar Sim, Excluir deverá retornar para a lista de registros 