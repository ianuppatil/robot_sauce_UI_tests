*** Settings ***
Resource    ${EXECDIR}${/}config${/}config.robot


*** Variables ***
${BASE_URL}                     https://www.saucedemo.com/
${STANDARD_USERNAME}            standard_user
${STANDARD_PASSWORD}            secret_sauce
${INVALID_PASSWORD}             wrong_password
${FIRST_NAME}                   Patil
${LAST_NAME}                    Anu
${POSTAL_CODE}                  411001
${SELENIUM_TIMEOUT}             10 seconds
${LOCAL_CHROMEDRIVER_PATH}      ${EXECDIR}${/}chromedriver.exe

@{CHROME_COMMON_ARGUMENTS}      --window-size=1920,1080    --disable-gpu    --no-sandbox    --disable-dev-shm-usage
@{CHROME_HEADLESS_ARGUMENTS}    --headless=new

