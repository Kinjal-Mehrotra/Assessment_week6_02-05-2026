*** Settings ***
Library  Collections
Library  RequestsLibrary
Resource  ../auth/bearer_token.robot

Suite Setup  Create a Session

*** Test Cases ***
Get all the addresses
    [Tags]  Address
    ${headers}=  Create Dictionary  Authorization=Bearer ${token}
    ${response}=  GET On Session  shopper_session  /shoppers/${SHOPPER_ID}/address  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200

Add a new address
    [Tags]  Address
    ${headers}=  Create Dictionary  Authorization=Bearer ${token}
    ${payload}=  Create Dictionary
    ...  addressId=0
    ...  buildingInfo=BlockA
    ...  city=Jaipur
    ...  country=India
    ...  landmark=coaching centre
    ...  name=K
    ...  phone=9999999999
    ...  pincode=432101
    ...  state=RJ
    ...  streetInfo=street1
    ...  type=home

    ${response}=  POST On Session  shopper_session  /shoppers/${SHOPPER_ID}/address  headers=${headers}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    ${body}=  Set Variable  ${response.json()}
    ${address_Id}=  Get From Dictionary    ${body}[data]  addressId
    Set Suite Variable    ${address_Id}
#    Set Global Variable    ${address_Id}

Get a particular address by addressId
    [Tags]  Address
    ${headers}=  Create Dictionary  Authorization=Bearer ${token}
    ${response}=  GET On Session  shopper_session  /shoppers/${SHOPPER_ID}/address/${address_Id}  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200

Update an added address
    [Tags]  Address
    ${headers}=  Create Dictionary  Authorization=Bearer ${token}
    ${payload}=  Create Dictionary
    ...  addressId=101
    ...  buildingInfo=BlockB
    ...  city=Jaipur
    ...  country=India
    ...  landmark=coaching centre
    ...  name=K
    ...  phone=9999999999
    ...  pincode=432101
    ...  state=RJ
    ...  streetInfo=street1
    ...  type=home

    ${response}=  PUT On Session  shopper_session  /shoppers/${SHOPPER_ID}/address/${address_Id}  headers=${headers}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    200

Delete an address
    [Tags]  Delete Address
    ${headers}=  Create Dictionary  Authorization=Bearer ${token}
    ${response}=  DELETE On Session  shopper_session  /shoppers/${SHOPPER_ID}/address/${address_Id}  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    204



