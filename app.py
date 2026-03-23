from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
PROJECT_DIR = ROOT / "expense-tracker"
APP_PATH = PROJECT_DIR / "app.py"
VENV_PYTHON = PROJECT_DIR / "venv" / "Scripts" / "python.exe"


def main() -> int:
    if not APP_PATH.exists():
        raise FileNotFoundError(f"Missing app entrypoint: {APP_PATH}")

    python_executable = VENV_PYTHON if VENV_PYTHON.exists() else Path(sys.executable)
    completed = subprocess.run([str(python_executable), str(APP_PATH)], cwd=PROJECT_DIR)
    return completed.returncode


if __name__ == "__main__":
    raise SystemExit(main())
