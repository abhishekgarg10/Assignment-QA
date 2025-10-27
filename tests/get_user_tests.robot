*** Settings ***
Resource    ../resources/api_resources.robot
Library     Collections

Get User Successfully
    [Documentation]    Verify that fetching an existing user returns 200 and valid data.
    Initialize Session

    ${response}=    Get User By ID    2
    Should Be Equal As Integers    ${response.status_code}    200
    Dictionary Should Contain Key    ${response.json()}    data
    Should Be Equal As Integers    ${response.json()["data"]["id"]}    2

Get Nonexistent User
    [Documentation]    Verify that fetching a nonexistent user returns 404.
    Initialize Session

    ${response}=    Get User By ID    999
    Should Be Equal As Integers    ${response.status_code}    404
