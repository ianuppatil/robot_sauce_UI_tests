# Robot Sauce UI Tests

UI automation for https://www.saucedemo.com/ using Robot Framework + SeleniumLibrary with a Page Object Model (POM) structure.

## What is covered

1. Login test (valid user)
2. Invalid login test (error validation)
3. Product sorting test (name and price)
4. Add to cart test
5. Checkout completion test

## Prerequisites

- Python 3.12+ installed and available in `PATH`
- Google Chrome installed (recommended for this suite)
- Internet access to install Python packages

## Project setup (local machine)

Run all commands from project root: `robot_sauce_UI_tests`

### Windows PowerShell

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

### macOS / Linux (bash/zsh)

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

## Run tests

### Run complete suite

```powershell
python -m robot -d reports tests\sauce_smoke_tests.robot
```

### Run a single test

```powershell
python -m robot -d reports -t "Login Test - Verify Products Page Opens" tests\sauce_smoke_tests.robot
```

### Run with command-line overrides

```powershell
python -m robot -d reports -v BROWSER:Chrome -v HEADLESS_BROWSER:True tests\sauce_smoke_tests.robot
```

## Browser configuration

Default configuration is in `config/config.robot`:

- `${BROWSER}`: `Chrome`, `Firefox`, or `Edge`
- `${HEADLESS_BROWSER}`: `${True}` or `${False}`

You can change these directly in `config/config.robot` or override at runtime with `-v` options.

## Driver behavior

- If `chromedriver.exe` exists in project root, Chrome execution uses it.
- If local driver is not present, framework tries:
  - `chromedriver` from system `PATH`, then
  - Selenium Manager resolution.

So committing `chromedriver.exe` is optional.

## Reports

After execution, Robot reports are available in `reports/`:

- `reports/output.xml`
- `reports/log.html`
- `reports/report.html`

## Common local troubleshooting

- **Chrome opens but test fails immediately**: verify Chrome is installed and up to date.
- **Driver errors**: place `chromedriver.exe` in project root or install driver in `PATH`.
- **Corporate proxy/network restrictions**: dependency install and Selenium Manager downloads may be blocked; use your internal package mirror/approved driver source.

## GitHub Actions

Pipeline file: `.github/workflows/robot-ui.yml`
This can be used for pipeline

Current pipeline runs on `windows-latest`, installs dependencies, executes the suite, and uploads `reports/` artifacts.

