# Robot Framework Login Test Automation

This repository provides a minimal Robot Framework test automation setup for login functionality at [Practice Test Automation](https://practicetestautomation.com/practice-test-login/), using the Browser library (Playwright-based).

## Folder Structure

```
resources/
  keywords/
    login_keywords.robot   # Custom keywords for login actions
  variables/
    login_variables.robot  # Test variables (URL, credentials)
tests/
  login_success.robot      # Positive login test
  login_negative.robot     # Negative login tests
results/                   # Test output and reports
```

## Setup Instructions

1. **Create and activate a Python virtual environment:**
   ```bash
   python3 -m venv venv
   source venv/bin/activate
   ```
2. **Install required libraries:**
   ```bash
   pip install robotframework robotframework-browser
   rfbrowser init
   ```
   > If you see a Playwright dependency warning, run:
   > ```bash
   > sudo npx playwright install-deps
   > ```

3. **Run tests:**
   ```bash
   robot tests/login_success.robot
   robot tests/login_negative.robot
   ```

## Credentials
- Username: `student`
- Password: `Password123`

## Adding/Editing Tests
- Add new test cases in the `tests/` folder.
- Add or update keywords in `resources/keywords/`.
- Update variables in `resources/variables/`.

## For Coding Agents (Copilot, etc.)
- This repo is structured for easy automation and extension.
- All test logic is modularized for agent-driven code generation.
- See [GitHub Copilot Coding Agent Best Practices](https://docs.github.com/en/copilot/tutorials/coding-agent/get-the-best-results) for optimal agent usage.

---

Feel free to extend this framework for more scenarios or integrate with CI/CD as needed.
