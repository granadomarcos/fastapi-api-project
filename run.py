import os
import subprocess
from dotenv import load_dotenv


# Load env variables
load_dotenv() 

env = os.environ.copy()
# Define PYTHONPATH for subprcess
env["PYTHONPATH"] = "src"  

subprocess.run(["uvicorn", "src.main:app", "--reload"], env=env)