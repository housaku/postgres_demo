import psycopg

# 接続情報
dsn = {
    "host": "localhost",
    "port": 5432,
    "dbname": "app_db",
    "user": "app_user",
    "password": "secret",
}


def main():
    with psycopg.connect(**dsn) as conn:
        with conn.cursor() as cur:
            cur.execute(
                """
                SELECT * FROM measurements ORDER BY measured_on, num, name;
                """
            )
            for row in cur:
                print(row)


if __name__ == "__main__":
    main()
