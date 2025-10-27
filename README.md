Robot Framework API Tests

This project contains automated API tests using Robot Framework and RequestsLibrary with APIs from Reqres.in
.

Create a virtual environment

python -m venv venv


Activate the virtual environment

Windows:

.\venv\Scripts\activate


macOS/Linux:

source venv/bin/activate


Install dependencies

pip install -r requirements.txt

Run Tests

Run all tests:

robot tests/


Run a specific test file:

robot tests/get_user_tests.robot

Notes

Make sure your network allows external HTTP requests (no blocking proxy).

Reports are generated in the project folder as report.html and log.html.