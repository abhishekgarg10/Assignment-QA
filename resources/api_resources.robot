*** Settings ***
Library    RequestsLibrary

${BASE_URL}    https://reqres.in/api

Initialize Session
    Create Session    reqres    ${BASE_URL}    verify=True

Get User By ID
    [Arguments]    ${user_id}
    ${response}=    GET On Session    reqres    /users/${user_id}
    RETURN    ${response}

Create User
    [Arguments]    ${name}    ${job}
    ${body}=    Create Dictionary    name=${name}    job=${job}
    ${response}=    POST On Session    reqres    /users    json=${body}
    RETURN    ${response}

Update User
    [Arguments]    ${user_id}    ${name}    ${job}
    ${body}=    Create Dictionary    name=${name}    job=${job}
    ${response}=    PUT On Session    reqres    /users/${user_id}    json=${body}
    RETURN    ${response}
