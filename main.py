import os
from pathlib import Path
from dotenv import load_dotenv


def main():
    load_dotenv(Path(__file__).resolve().parent / ".env")
    app_name = os.getenv("APP_NAME", "").strip()
    api_key = os.getenv("API_KEY", "").strip()

    if not app_name:
        raise SystemExit("Error: APP_NAME is missing. Set it in .env.")
    if not api_key:
        raise SystemExit("Error: API_KEY is missing. Set it in .env.")

    print(f"App name: {app_name}")
    print(f"API_KEY loaded: {bool(api_key)}")


if __name__ == "__main__":
    main()
