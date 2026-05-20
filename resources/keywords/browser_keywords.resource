*** Settings ***
Library     OperatingSystem
Library     SeleniumLibrary
Resource    ../variables/sauce_variables.resource


*** Keywords ***
Open Browser To Sauce Demo
    # Ensure every test starts with a clean, freshly launched browser session.
    Run Keyword And Ignore Error    Delete All Cookies
    Run Keyword And Ignore Error    Close All Browsers
    Set Selenium Timeout    ${SELENIUM_TIMEOUT}
    ${browser_name}=    Evaluate    str($BROWSER).strip().lower()

    IF    '${browser_name}' == 'chrome'
        ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
        ${chrome_prefs}=    Evaluate    {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False}
        Call Method    ${chrome_options}    add_experimental_option    prefs    ${chrome_prefs}
        FOR    ${argument}    IN    @{CHROME_COMMON_ARGUMENTS}
            Call Method    ${chrome_options}    add_argument    ${argument}
        END
        IF    ${HEADLESS_BROWSER}
            FOR    ${argument}    IN    @{CHROME_HEADLESS_ARGUMENTS}
                Call Method    ${chrome_options}    add_argument    ${argument}
            END
        END

        ${chrome_binary}=    Resolve Chrome Binary Path
        IF    $chrome_binary
            Evaluate    setattr($chrome_options, 'binary_location', $chrome_binary)
        END

        ${driver_path}=    Resolve Chromedriver Path
        IF    $driver_path
            ${service}=    Evaluate    __import__('selenium.webdriver.chrome.service', fromlist=['Service']).Service(executable_path=$driver_path)
            Create Webdriver    Chrome    options=${chrome_options}    service=${service}
        ELSE
            Create Webdriver    Chrome    options=${chrome_options}
        END
    ELSE IF    '${browser_name}' == 'firefox'
        ${firefox_options}=    Evaluate    sys.modules['selenium.webdriver'].FirefoxOptions()    sys, selenium.webdriver
        IF    ${HEADLESS_BROWSER}
            Call Method    ${firefox_options}    add_argument    --headless
        END
        Create Webdriver    Firefox    options=${firefox_options}
    ELSE IF    '${browser_name}' == 'edge'
        ${edge_options}=    Evaluate    sys.modules['selenium.webdriver'].EdgeOptions()    sys, selenium.webdriver
        FOR    ${argument}    IN    @{CHROME_COMMON_ARGUMENTS}
            Call Method    ${edge_options}    add_argument    ${argument}
        END
        IF    ${HEADLESS_BROWSER}
            FOR    ${argument}    IN    @{CHROME_HEADLESS_ARGUMENTS}
                Call Method    ${edge_options}    add_argument    ${argument}
            END
        END
        Create Webdriver    Edge    options=${edge_options}
    ELSE
        Fail    Unsupported browser '${BROWSER}'. Supported values: Chrome, Firefox, Edge.
    END

    IF    not ${HEADLESS_BROWSER}
        Run Keyword And Ignore Error    Maximize Browser Window
    END

    Go To    ${BASE_URL}
    Delete All Cookies
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    ${LOGIN_BUTTON}

Close Browser Session
    Run Keyword And Ignore Error    Capture Page Screenshot
    Close Browser

Resolve Chromedriver Path
    ${local_driver}=    Normalize Path    ${LOCAL_CHROMEDRIVER_PATH}
    ${local_exists}=    Run Keyword And Return Status    File Should Exist    ${local_driver}
    IF    ${local_exists}
        RETURN    ${local_driver}
    END
    ${path_driver}=    Evaluate    __import__('shutil').which('chromedriver')
    IF    $path_driver
        RETURN    ${path_driver}
    END
    RETURN    ${EMPTY}

Resolve Chrome Binary Path
    ${env_chrome}=    Get Environment Variable    CHROME_BIN    ${EMPTY}
    IF    $env_chrome
        RETURN    ${env_chrome}
    END

    ${windows_chrome}=    Set Variable    C:${/}Program Files${/}Google${/}Chrome${/}Application${/}chrome.exe
    ${windows_exists}=    Run Keyword And Return Status    File Should Exist    ${windows_chrome}
    IF    ${windows_exists}
        RETURN    ${windows_chrome}
    END

    ${path_chrome}=    Evaluate    __import__('shutil').which('google-chrome') or __import__('shutil').which('chrome')
    IF    $path_chrome
        RETURN    ${path_chrome}
    END
    RETURN    ${EMPTY}

