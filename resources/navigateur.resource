*** Settings ***
Library     SeleniumLibrary
Resource    variables.robot


*** Keywords ***

ouvrir le navigateur et accéder à l'application
    ${options}=    Evaluate
    ...    selenium.webdriver.ChromeOptions()
    ...    modules=selenium.webdriver

    Call Method
    ...    ${options}
    ...    add_argument
    ...    --window-size\=1920,1080

    Call Method
    ...    ${options}
    ...    add_argument
    ...    --disable-notifications

    Call Method
    ...    ${options}
    ...    add_argument
    ...    --disable-popup-blocking

    # Exception HTTP pour la plateforme de test HOMEY
    Call Method
    ...    ${options}
    ...    add_argument
    ...    --unsafely-treat-insecure-origin-as-secure\=http://livraison3.testacademy.fr

    IF    $JENKINS_URL
        Call Method
        ...    ${options}
        ...    add_argument
        ...    --headless\=new
    END

    Open Browser
    ...    ${URL}
    ...    ${navigateur}
    ...    options=${options}

    Set Window Size    1920    1080

    Wait Until Page Contains Element
    ...    css=body
    ...    15s


fermer le navigateur
    Close All Browsers
