*** Settings ***
Library  Collections
Library  RequestsLibrary
Resource  ../auth/bearer_token.robot

Suite Setup  Create a Session

*** Test Cases ***

Get all products from cart
    [Tags]  Cart
    ${response}=  GET On Session  shopper_session  /shoppers/${SHOPPER_ID}/carts  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200

Add product to the cart
    [Tags]  Cart
    ${payload}=  Create Dictionary
    ...  productId=61
    ...  quantity=2
    ${response}=  POST On Session  shopper_session  /shoppers/${SHOPPER_ID}/carts  json=${payload}  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    201
    ${body}=  Set Variable  ${response.json()}

    ${product_id}=  Get From Dictionary    ${body}[data]    productId
    Set Suite Variable    ${product_id}

    ${item_id}=  Get From Dictionary    ${body}[data]    itemId
    Set Suite Variable    ${item_id}

Update a product in cart
    [Tags]  Cart
    ${payload}=  Create Dictionary
    ...  productId=${product_id}
    ...  quantity=1
    ${response}=  PUT On Session  shopper_session  /shoppers/${SHOPPER_ID}/carts/${item_id}  json=${payload}  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200

Delete a product in the cart
    [Tags]  Delete Cart
    ${response}=  DELETE On Session  shopper_session  /shoppers/${SHOPPER_ID}/carts/${product_id}  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200
