# Your First Clean Repository

A minimal Python project demonstrating virtual environments, reproducible dependencies, Git hygiene, and safe environment-based configuration. It prints an application name and confirms whether an API key is loaded without displaying the key.

## 1. Setup

Prerequisites: Git and Python 3.10 or newer.

On macOS or Linux, open a terminal and run:

```bash
git clone https://github.com/lol666853/sam_1313.git
cd sam_1313
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

On Windows PowerShell, use:

```powershell
git clone https://github.com/lol666853/sam_1313.git
cd sam_1313
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

## 2. Configuration

Copy the example configuration into a private local file.

macOS/Linux:

```bash
cp .env.example .env
```

Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

Open .env in a text editor and replace the placeholders:

| Variable | Description |
| --- | --- |
| APP_NAME | Required display name, for example Clean Repository. |
| API_KEY | Required nonempty private value. For this demonstration, use a locally generated dummy key; no external API is contacted. |

Never commit .env or place a real secret in source code. Both .env and .venv/ are excluded by .gitignore.

## 3. Run the program

With the virtual environment activated:

```bash
python main.py
```

Expected output with APP_NAME set to Clean Repository and a nonempty API_KEY:

```text
App name: Clean Repository
API_KEY loaded: True
```

If either required variable is missing or empty, the program exits with a clear error message and a nonzero exit code. The API key itself is never printed.

## 4. Dependencies

The project uses python-dotenv to read local configuration and includes requests as an additional declared dependency. All dependency versions are pinned in requirements.txt.

To regenerate the dependency list after installing packages in a fresh virtual environment:

```bash
python -m pip freeze > requirements.txt
```
