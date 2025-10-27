*** Settings ***
Resource    ../resources/api_resources.robot
Library     Collections

Create User Successfully
    [Documentation]    Verify that creating a user returns 201 and includes expected fields.
    Initialize Session

    ${response}=    Create User    Abhishek Garg    Developer
    Should Be Equal As Integers    ${response.status_code}    201
    Dictionary Should Contain Key    ${response.json()}    id
    Dictionary Should Contain Key    ${response.json()}    createdAt

Create User Without Name
    [Documentation]    Verify that creating a user without name may result in mock response.
    Initialize Session

    ${body}=    Create Dictionary    job=Tester
    ${response}=    Post Request    reqres    /users    data=${body}
    Log To Console    ${response.json()}
    Should Be True    ${response.status_code} in [200, 201, 400]
