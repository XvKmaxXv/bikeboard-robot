import os

from dotenv import find_dotenv, load_dotenv

load_dotenv(find_dotenv(usecwd=True))

BASE_URL = os.getenv("BASE_URL", "http://localhost:3000")
BROWSER = os.getenv("BROWSER", "chromium")
