*** Settings ***
Library     SeleniumLibrary
Library     OperatingSystem
Library     RequestsLibrary
Suite Teardown  Close All Browsers
Suite Setup     Effacement des anciens fichiers Selenium

*** Variables ***
${Siteweb}            https://parabank.parasoft.com/
${password}           Clement3@
${Wrongpassword}      Clement
${accountnumber}           14676
${username}           clemsong228
${montant}            1000
${from_options}=    Get List Items    id=fromAccountId
${to_options}=      Get List Items    id=toAccountId
${AccountP}            12345
${Epargne}            12456
*** Test Cases ***
Bonne connexion
    [Tags]                robot:skip
   Test de connexion valide
Mauvaise connexion
    [Tags]                robot:skip
   Test de connexion invalide
Tranfert d'argent de compte a compte
    [Tags]                 robot:skip
    Tranfert d'argent





*** Keywords ***
Test de connexion valide
        [Tags]
        Open Browser        ${Siteweb}           Chrome
        Page Should Contain         Customer Login
        Input Text          username            ${username}
        Input Password      password            ${password}
        Click Button     //*[@id="loginPanel"]/form/div[3]/input
        Page Should Contain      Accounts Overview

Test de connexion invalide
        [Tags]
        Open Browser        ${Siteweb}            Chrome
        Page Should Contain            Customer Login
       # Page Should Contain            //*[@id="leftPanel"]/h2
        Input Text          username            ${username}
        Input Password      password           ${Wrongpassword}
        Click Button     //*[@id="loginPanel"]/form/div[3]/input
        Page Should Contain  An internal error has occurred and has been logged.
Tranfert d'argent
    [Tags]
    Open Browser        ${Siteweb}            Chrome
    Page Should Contain         Customer Login
    Input Text          username            ${username}
    Input Password      password           ${password}
    Click Button     //*[@id="loginPanel"]/form/div[3]/input
    Page Should Contain      Accounts Overview
    Sleep                0.8s
    Click Element        //*[@id="leftPanel"]/ul/li[3]/a
    Sleep                0.5s
    Page Should Contain        Amount
    Clear Element Text     id=amount
    Input Text            //*[@id="amount"]            ${montant}
    Select From List By Value        id="fromAccountId"        ${from_options}[0]
    Select From List By Value        id="toAccountId"           ${to_options}[0]
    Click Button        //*[@id="transferForm"]/div[2]/input
    Page Should Contain          Transfer Complete!

Effacement des anciens fichiers Selenium
    Remove File        geckodriver-*.log
    Remove File        selenium-screenshot-*.png






