from pathlib import Path

# Project root directory
BASE_DIR = Path(__file__).parent.parent.absolute()

# Data directory
DATA_DIR = BASE_DIR / "data"

# Database paths
DATABASE_PATH = DATA_DIR / "data.db"
DATABASE_URL = f"sqlite:///{DATABASE_PATH}"
