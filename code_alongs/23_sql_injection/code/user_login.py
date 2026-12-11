import duckdb
from constants import DB_PATH

username = input("namn") #"alice"
password = input("lös") #"supersecret1"

with duckdb.connect(DB_PATH) as conn:
    results = conn.sql("FROM users;").df()
    print(results)

    results = conn.sql(f"""--sql
        SELECT * FROM users
        WHERE username = '{username}' AND password = '{password}'
        """)

    if results: 
        print("You have logged in")
        print("Eat all the ice cream you want!")
    else:
        print("login failed")

