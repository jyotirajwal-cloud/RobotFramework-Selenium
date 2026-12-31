# Selenium + Robot Framework UI & API Automation Framework

![Robot Framework UI + API Tests](https://github.com/jyotirajwal-cloud/RobotFramework-Selenium/actions/workflows/robot-tests.yml/badge.svg)

## Project Overview

This project is an end-to-end test automation framework developed using **Robot Framework, Python, SeleniumLibrary and RequestsLibrary**.

It combines **UI automation and REST API automation** in a single framework.

The UI automation covers the SauceDemo e-commerce application and follows the **Page Object Model (POM)** design pattern.

The API automation uses JSONPlaceholder to validate REST API operations, HTTP status codes and response payloads.

The project is integrated with **GitHub Actions** for automated test execution, including scheduled nightly runs.

## Tech Stack

- Python 3.12
- Robot Framework
- SeleniumLibrary
- RequestsLibrary
- Selenium WebDriver
- REST API Testing
- Google Chrome
- PyCharm
- Git and GitHub
- GitHub Actions

## Project Structure

```text
RobotFramework-Selenium/
│
├── .github/
│   └── workflows/
│       └── robot-tests.yml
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
├── API/
│   ├── Resources/
│   │   └── APIResources.robot
│   ├── TestCases/
│   │   └── APITest.robot
│   └── TestData/
│       └── APIData.robot
│
├── .gitignore
└── README.md
```

## UI Automation – SeleniumLibrary

### Application Under Test

[https://www.saucedemo.com/](https://www.saucedemo.com/)

### Automated Test Scenarios

1. Verify successful login.
2. Verify invalid login credentials.
3. Verify products are displayed.
4. Verify adding and removing a product from the cart.
5. Verify the complete checkout flow and order confirmation.

### UI Framework Features

- Page Object Model (POM).
- Reusable Robot Framework keywords.
- Centralized test data management.
- Common test setup and suite teardown.
- SeleniumLibrary browser automation.
- Headless Chrome execution support.

## API Automation – RequestsLibrary

### API Under Test

[https://jsonplaceholder.typicode.com](https://jsonplaceholder.typicode.com)

### Automated Test Scenarios

| Test Scenario | HTTP Method | Expected Status |
|---|---|---|
| Retrieve an existing post | GET | 200 |
| Create a new post | POST | 201 |
| Update an existing post | PUT | 200 |
| Delete a post | DELETE | 200 |
| Retrieve an invalid post | GET | 404 |

### API Framework Features

- REST API automation using RequestsLibrary.
- Reusable API session and request keywords.
- Centralized API test data.
- HTTP status code validation.
- JSON response payload validation.
- Positive and negative API testing.

**Note:** JSONPlaceholder is a fake REST API for testing and prototyping. POST, PUT and DELETE operations return simulated responses and do not permanently modify the server's data.

## Installation and Setup

Install Python and Google Chrome.

Install the required Python packages:

```bash
python -m pip install robotframework
python -m pip install robotframework-seleniumlibrary
python -m pip install robotframework-requests
```

## Test Execution

Run all UI automation tests:

```bash
python -m robot TestCases/
```

Run all API automation tests:

```bash
python -m robot API/TestCases/
```

Run the complete UI and API regression suite:

```bash
python -m robot TestCases/ API/TestCases/
```

Run UI tests in headless mode:

```bash
python -m robot --variable HEADLESS:True TestCases/
```

## Test Execution Results

The framework contains **10 automated test scenarios**:

- 5 UI automation test cases.
- 5 API automation test cases.

All 10 tests have passed in the local combined regression execution.

## CI/CD Integration – GitHub Actions

The project is integrated with **GitHub Actions** to execute UI and API automation tests.

### Workflow Features

- Automated test execution using GitHub Actions.
- Headless Chrome browser execution.
- Python 3.12 environment setup.
- Automatic dependency installation.
- Manual workflow execution using `workflow_dispatch`.
- Scheduled nightly execution at 11:30 PM IST.
- Combined UI and API regression execution.
- Automatic Robot Framework report generation.
- Uploading execution reports as downloadable artifacts.

### CI/CD Workflow

1. GitHub Actions checks out the repository.
2. Sets up Python and Chrome.
3. Installs Robot Framework, SeleniumLibrary and RequestsLibrary.
4. Executes UI and API test suites in headless mode.
5. Generates HTML and XML execution reports.
6. Uploads reports as GitHub Actions artifacts.

### Test Reports

After workflow execution, the following reports are generated:

- `report.html` – Test execution summary.
- `log.html` – Detailed execution logs.
- `output.xml` – Machine-readable test execution results.

Reports are uploaded as GitHub Actions artifacts and can be downloaded from the workflow run summary.

## GitHub Repository

[RobotFramework-Selenium](https://github.com/jyotirajwal-cloud/RobotFramework-Selenium)

## Author

**SDET QA**

Technologies: Python | Robot Framework | Selenium | RequestsLibrary | REST API | GitHub Actions