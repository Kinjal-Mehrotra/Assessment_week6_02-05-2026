*** Settings ***
Library  RequestsLibrary
Library  Collections


*** Variables ***
${BASE_URL}  https://www.shoppersstack.com/shopping
${USER_EMAIL}  abc45632314@gmail.com
${USER_PASSWORD}  abcdef
${USER_ROLE}  SHOPPER

*** Keywords ***
Get Bearer Token
    Create Session    auth_session    ${BASE_URL}  verify=False

    ${payload}=  Create Dictionary
    ...  email=${USER_EMAIL}
    ...  password=${USER_PASSWORD}
    ...  role=${USER_ROLE}

    ${response}=  POST On Session  auth_session  /users/login  json=${payload}

    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=  Set Variable  ${response.json()}
    ${token}=  Get From Dictionary    ${body}[data]    jwtToken
    ${SHOPPER_ID}=  Get From Dictionary    ${body}[data]    userId
    Set Suite Variable  ${token}

    Set Suite Variable    ${SHOPPER_ID}
    ${headers}=  Create Dictionary  Authorization=Bearer ${token}
    Set Suite Variable    ${headers}


Create a Session
    Create Session    shopper_session    ${BASE_URL}  verify=False
    Get Bearer Token

