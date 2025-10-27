*** Settings ***
Resource    ../resources/api_resources.robot
Library     Collections

Update User Successfully
    [Documentation]    Verify that updating user data returns 200 and includes updatedAt.
    Initialize Session

    ${response}=    Update User    2    Abhishek Garg    Manager
    Should Be Equal As Integers    ${response.status_code}    200
    Dictionary Should Contain Key    ${response.json()}    updatedAt

Update User With Empty Data
    [Documentation]    Verify behavior when sending empty body.
    Initialize Session

    ${body}=    Create Dictionary
    ${response}=    Put Request    reqres    /users/2    data=${body}
    Should Be Equal As Integers    ${response.status_code}    200
