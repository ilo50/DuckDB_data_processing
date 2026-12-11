from pathlib import Path

DB_PATH = Path(__file__).parent / "glassiker.duckdb"

print(DB_PATH)

if __name__ == "__main__":
    print(DB_PATH)