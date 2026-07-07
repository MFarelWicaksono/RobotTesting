*** Settings ***
Library          SeleniumLibrary
Test Setup       Buka Browser Dan Ke Halaman Login
Test Teardown    Close Browser

*** Variables ***
${URL}           https://practicetestautomation.com/practice-test-login/
${BROWSER}       Chrome

*** Test Cases ***

TC-01: Login Berhasil (Positive Test)
    Input Text           id=username    student
    Input Password       id=password    Password123
    Click Button         id=submit
    Page Should Contain  Logged In Successfully

TC-02: Login Gagal - Password Salah
    Input Text           id=username    student
    Input Password       id=password    salah123
    Click Button         id=submit
    Page Should Contain  Your password is invalid!

TC-03: Login Gagal - Username Salah
    Input Text           id=username    admin
    Input Password       id=password    Password123
    Click Button         id=submit
    Page Should Contain  Your username is invalid!

TC-04: Login Gagal - Username Kosong
    Input Password       id=password    Password123
    Click Button         id=submit
    Page Should Contain  Your username is invalid!

TC-05: Login Gagal - Password Kosong
    Input Text           id=username    student
    Click Button         id=submit
    Page Should Contain  Your password is invalid!


*** Keywords ***
Buka Browser Dan Ke Halaman Login
    Open Browser        ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed  0.5 seconds  