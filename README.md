# Selenium + Robot Framework Automation Framework

## Project Overview

This project is an end-to-end web automation framework developed using **Robot Framework, SeleniumLibrary and Python**.

The framework automates the SauceDemo e-commerce application and follows the **Page Object Model (POM)** design pattern to improve code reusability, maintainability and readability.

## Tech Stack

- Python
- Robot Framework
- SeleniumLibrary
- Selenium WebDriver
- Google Chrome
- PyCharm
- Git and GitHub

## Project Structure

RobotFramework-Selenium/
│
├── Pages/
│   ├── LoginPage.robot
│   ├── ProductsPage.robot
│   ├── CartPage.robot
│   └── CheckoutPage.robot
│
├── TestCases/
│   ├── LoginTest.robot
│   ├── ProductsTest.robot
│   ├── CartTest.robot
│   └── CheckoutTest.robot
│
├── TestData/
│   └── TestData.robot
│
├── .gitignore
└── README.md

## Automated Test Scenarios

1. Verify successful login.
2. Verify invalid login credentials.
3. Verify products are displayed.
4. Verify adding and removing a product from the cart.
5. Verify the complete checkout flow and order confirmation.

## Framework Features

- Page Object Model (POM).
- Reusable Robot Framework keywords.
- Centralized test data management.
- Common test setup and suite teardown.
- SeleniumLibrary browser automation.
- Git-based version control.

## Installation and Setup

Install Python and Google Chrome.

Install the required Python packages:

python -m pip install robotframework
python -m pip install robotframework-seleniumlibrary

## Execution

**Run all test suites:**

robot TestCases/

**Run an individual test suite:**

robot TestCases/CheckoutTest.robot

## Test Execution Results

The framework currently contains **5 automated test cases**, all of which have passed successfully.

## CI/CD Integration – GitHub Actions

This project is integrated with **GitHub Actions** to automatically execute Robot Framework Selenium test cases.

### Workflow Features

- Automated test execution using GitHub Actions.
- Headless Chrome browser execution.
- Python 3.12 environment setup.
- Automatic installation of Robot Framework and SeleniumLibrary dependencies.
- Manual workflow execution using `workflow_dispatch`.
- Scheduled nightly execution at 11:30 PM IST.
- Automatic generation of Robot Framework execution reports.

### Test Reports

After every workflow execution, the following reports are generated:

- `report.html` – Test execution summary.
- `log.html` – Detailed execution logs.
- `output.xml` – Machine-readable test execution results.

Reports are uploaded as GitHub Actions artifacts and can be downloaded from the workflow run summary.

### CI/CD Workflow

1. GitHub Actions checks out the repository.
2. Sets up Python and Chrome.
3. Installs required dependencies.
4. Executes Robot Framework test cases in headless mode.
5. Generates execution reports.
6. Uploads reports as downloadable artifacts.


## Application Under Test

https://www.saucedemo.com/

## Author

SDET QA 

Technologies: Selenium, Robot Framework, Python and GitHub
