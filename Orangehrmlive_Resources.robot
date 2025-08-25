*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${URL}    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${Campo_username}                    //input[@name="username"]
${Campo_password}                    //input[@name="password"]    
${Button_Login}                      //button[@type="submit"]
${Txt_Dashboard}                     //span[@class="oxd-topbar-header-breadcrumb"][contains(.,'Dashboard')]
${Txt_Invalid credentials}           //p[@class="oxd-text oxd-text--p oxd-alert-content-text"][contains(.,'Invalid credentials')]
${Button_Admin}                      [href="/web/index.php/admin/viewAdminModule"]
${Button_Add}                        //button[@type="button"][@class="oxd-button oxd-button--medium oxd-button--secondary"]
${Txt_User_Role}                     (//div[@class="oxd-input-group__label-wrapper"])[1]
${Button_User_Role}                  //form[contains(@class,'oxd-form')]/div[1]/div/div[1]/div/div[2]/div/div/div[2]/i
${Txt_Employee_Name}                 (//div[@class="oxd-input-group__label-wrapper"])[2]
${Campo_Employee_Name}               //input[@placeholder="Type for hints..."]
${Button_Employee_Name}              //div[@class="oxd-autocomplete-dropdown --positon-botton"]
${Txt_Status}                        (//div[@class="oxd-input-group__label-wrapper"])[3]
${Button_Status}                     (//div//i[@class="oxd-icon bi-caret-down-fill oxd-select-text--arrow"])[2]   
${Txt_Username}                      (//div[@class="oxd-input-group__label-wrapper"])[4]
${Campo_Username}                    (//input[@class="oxd-input oxd-input--active"])[2]
${Button_Alterar_Senha}              //span[@class="oxd-checkbox-input oxd-checkbox-input--active --label-right oxd-checkbox-input"]
${Txt_Password}                      (//div[@class="oxd-input-group__label-wrapper"])[5]
${Campo_New_Password}                    //div[contains(@class,'user-password-cell')]/div/div[2]/input
${Txt_Confirm_Password}              (//div[@class="oxd-input-group__label-wrapper"])[6]
${Campo_Confirm_Password}            //div[contains(@class,'user-password-row')]/div/div[2]/div/div[2]/input
${Button_Salvar}                     //button[@type="submit"]
${Button_Editar}                     (//button[@type="button"][@class="oxd-icon-button oxd-table-cell-action-space"])[2]
${Button_Excluir}                    (//button[@type="button"])[11]
${button_Não_Cancelar}               //button[@type="button"][@class="oxd-button oxd-button--medium oxd-button--ghost orangehrm-button-margin"]
${Button_Sim_Excluir}                //button[@type="button"][@class="oxd-button oxd-button--medium oxd-button--label-danger orangehrm-button-margin"]
${Txt_Admin}                         //span//h6[contains(.,"Admin")]

*** Keywords ***
Abrir o Navegador 
    Open Browser    browser=chrome
    Maximize Browser Window
    
Fechar o Navegador
    Close Browser 

Acessar o site do OrangeHRM
    Go To    url=${URL}    

Ao visualizar o campo Username adicionar o usuário "Admin" 
    Sleep    2 
    Input Text   ${Campo_username}       text=Admin
E após adicionar o usuário no campo Password adicionar a senha "admin123"
    Sleep    2
    Input Text    ${Campo_password}    text=admin123
E em seguida clicar no botão Login 
    Sleep    2
    Click Button    ${Button_Login}
Após efetuar o login deverá ser apresentado o nome dashboard
    Sleep    2
    Wait Until Element Is Visible    ${Txt_Dashboard}
Ao visualizar o campo Username adicionar o usuário "Ademir" 
    Sleep    2
    Input Text   ${Campo_username}       text=Ademir
E após adicionar o usuário no campo Password adicionar a senha "ademir123"
    Sleep    2
    Input Text    ${Campo_password}    text=ademir123
Será apresentado uma mensagem de credencial inválida "Invalid credentials"
    Sleep    2
    Wait Until Element Is Visible    ${Txt_Invalid credentials}
Após efetuar o login e se deparar com o Dashboard vamos clicar na opção "Admin"
    Sleep    15
    Go To    url=https://opensource-demo.orangehrmlive.com/web/index.php/admin/viewSystemUsers

E clicar no botão + Add 
    Sleep    5
    Click Button    ${Button_Add} 

Em seguida será necessário informar os dados do usuário, como função, status, nome do funcionário, nome de usuário e senha 
    Sleep    5
    Wait Until Element Is Visible    ${Txt_User_Role}             
    Click Button       ${Button_User_Role}          
    Wait Until Element Is Visible     ${Txt_Employee_Name}    
    Click Button       ${Button_Status} 
    Wait Until Element Is Visible     ${Txt_Username}        
    Input Text         ${Campo_Employee_Name}     text=Rebecca  
    Sleep    5
    Click Button       ${Button_Employee_Name} 
    Wait Until Element Is Visible    ${Txt_Status}                 
    Input Text         ${Campo_Username}          text=Rebecca1234     
    Wait Until Element Is Visible    ${Txt_Password}              
    Input Text         ${Campo_Password}          text=Rebecca4321      
    Wait Until Element Is Visible    ${Txt_Confirm_Password}      
    Input Text         ${Campo_Confirm_Password}  text=Rebecca4321     
    
E após preencher todos os dados necessários, devemos clicar em Salvar para adicionar o usuario. 
    Sleep    5
    Click Button    ${Button_Salvar}

Deverá ser apresentada a lista de Registros ao clicar no lápis, será possível editar o usuário selecionado
    Sleep    5
    Click Button   ${Button_Editar}

Será apresentada a seguinte opção para alteração função do usuário, Status, Nome do funcionário, Nome de usuário e Alterar a senha 
    Sleep    5
    Wait Until Element Is Visible     ${Txt_User_Role}  
    Wait Until Element Is Visible     ${Txt_Employee_Name}             
    Wait Until Element Is Visible     ${Txt_Username}  
    Wait Until Element Is Visible     ${Txt_Status} 

Ao selecionar Sim para alterar a senha será apresentado novos campos como Senha e Confirma sua senha 
    Sleep    5
    Click Element   ${Button_Alterar_Senha}  
    Sleep    5
    Input Text         ${Campo_New_Password}          text=admin1234     
    Sleep    5
    Input Text         ${Campo_Confirm_Password}  text=admin1234

E assim que alterar a senha vamos clicar no botão Salvar. 
    Sleep    5
    Click Button    ${Button_Salvar}
Deverá ser apresentada a lista de Resgistros ao clicar na lixeira, retornará uma mensagem de confirmação com as opções Não, Cancelar e Sem, Excluir
    Sleep    5
    Click Button  ${Button_Excluir}         

Ao selecionar Não, cancelar deverá retornar para a lista de registros sem excluir aquele usuário selecionado.
    Sleep    5
    Click Button  ${button_Não_Cancelar}  
    Wait Until Element Is Visible     ${Txt_Admin}  

Ao selecionar Sim, Excluir deverá retornar para a lista de registros 
    Sleep    5
    Click Button  ${Button_Sim_Excluir}  
    Wait Until Element Is Visible     ${Txt_Admin}  
