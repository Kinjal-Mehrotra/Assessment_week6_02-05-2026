*** Settings ***
Library  Collections
Library  RequestsLibrary
Resource  ../auth/bearer_token.robot

Suite Setup  Create a Session

*** Test Cases ***
Return all default products
    ${qp}=  Create Dictionary  zoneId=ALPHA
    ${headers}=  Create Dictionary  Authorization=Bearer ${token}
    ${response}=  GET On Session  shopper_session  /products/alpha  params=${qp}  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200