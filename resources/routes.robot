*** Settings ***
Resource          ../resources/base.robot

*** Variables ***
#URLs
${URL_PLACEHOLDER}    https://jsonplaceholder.typicode.com
${URL_DUMMY}          https://dummyjson.com

#APIs
${API_LOGIN}              ${URL_DUMMY}/auth/login
${API_DUMMY_ME}           ${URL_DUMMY}/auth/me
${API_REFRESH}            ${URL_DUMMY}/auth/refresh
${API_ADDPRODUTO}         ${URL_DUMMY}/products/add