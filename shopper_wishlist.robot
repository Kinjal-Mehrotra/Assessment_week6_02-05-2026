*** Settings ***
Library  Collections
Library  RequestsLibrary
Resource  ../auth/bearer_token.robot

Suite Setup  Create a Session

*** Test Cases ***
Add a product to wishlist
    [Tags]  Wishlist
    ${payload}=  Create Dictionary
    ...  productId=58
    ...  quantity=1
    ${response}=  POST On Session  shopper_session  /shoppers/${SHOPPER_ID}/wishlist  headers=${headers}  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    ${body}=  Set Variable  ${response.json()}
    ${product_id}=  Get From Dictionary    ${body}[data]    productId
    Set Suite Variable    ${product_id}

Get all the products from wishlist
    [Tags]  Wishlist
    ${response}=  GET On Session  shopper_session  /shoppers/${SHOPPER_ID}/wishlist  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200

Delete a product from wishlist
    [Tags]  Delete Wishlist
    ${response}=  DELETE On Session  shopper_session  /shoppers/${SHOPPER_ID}/wishlist/${product_id}  headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    204
