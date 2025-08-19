# Python backend developer test

## Repository organization

```text
├── src/
│   ├── __init__.py
│   ├── main.py                   # Initializes the API
│   ├── api/
│   │   ├── __init__.py
│   │   ├── schemas.py
│   │   └── spectrum.py           # Spectrum endpoint
│   └── utils/
│       ├── __init__.py
│       └── signal_processing.py  # Signal generator
│
├── tests/                        # Tests folder
│   ├── __init__.py
│   └── api/
│       ├── __init__.py
│       ├── conftest.py
│       └── test_spectrum.py      # Test the spectrum endpoint
│
├── .env
├── .gitignore
├── Dockerfile                    # Docker file to run the app locally
├── pytest.ini
├── README.md                     # Documentation
├── requirements.txt              # Required libraries
└── run.py                        # Script to run the application
```



## Follow the steps below to run the application in local environment

- Create a virtual environment with:
python -m venv venv

- Activate the virtual environment with:
venv\Scripts\activate

- Install the required libraries with:
pip install -r requirements.txt

- Run the application with:
\test-backend-python-developer-marcos-granado> python run.py

- On your browser, you can check the API swagger: 
http://127.0.0.1:8000/docs 

- For test the endpoint for valid response:
http://127.0.0.1:8000/spectrum?nperseg=1024&window=hann

Exemplo de resultado:
```json
{
  "frequencies": [0.0, 39.723, 67.125, ...],
  "amplitudes": [1.1e-5, 2.4e-5, ...],
  "status": "success"
}
```
In order to run the **tests**, run the command pytest on powershell:

\test-backend-python-developer-marcos-granado> pytest


## Running from  DOCKER file 

To run the application with Docker in local environment, run the following commands:

- docker build -t spectrum-api .
- docker run -p 8000:8000 spectrum-api

Then, access the application:
On your browser, you can check the API swagger: 
http://127.0.0.1:8000/docs 

For test the endpoint for valid response:
http://127.0.0.1:8000/spectrum?nperseg=1024&window=hann
