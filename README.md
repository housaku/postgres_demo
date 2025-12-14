

# Postgres Demo

DockerでデプロイしたRDBして、その操作を行うPythonアプリを準備する。


## Docker設定

Docker imageをビルドする。
docker composeで起動する。
~~~ sh
$ docker build -t my-postgres:18.1 .
$ docker compose build
$ docker compose up -d
~~~

docker composeでの状態/ログ確認
~~~ sh
$ docker compose ps
$ docker compose logs
~~~

DBを破棄しつつ、docker composeで終了する。
~~~ sh
$ docker compose down -v
~~~ sh


~~~ sh
$ docker compose exec -T db psql -U app_user -d app_db -v ON_ERROR_STOP=1 -tA -c "SELECT now();"
$ docker compose exec -T db psql -U app_user -d app_db -v ON_ERROR_STOP=1 -tA -c "SELECT count(*) FROM measurements;"
$ docker compose exec -T db psql -U app_user -d app_db -v ON_ERROR_STOP=1 -tA -c "SELECT * FROM measurements ORDER BY measured_on, num, name;"
~~~

~~~ sh
$ sudo apt install postgresql-client
$ PGPASSWORD=secret psql -h localhost -p 5432 -U app_user -d app_db -v ON_ERROR_STOP=1 -tA -c "SELECT version();"
$ PGPASSWORD=secret psql -h localhost -p 5432 -U app_user -d app_db -v ON_ERROR_STOP=1 -tA -c "SELECT now();"
$ PGPASSWORD=secret psql -h localhost -p 5432 -U app_user -d app_db -v ON_ERROR_STOP=1 -tA -c "SELECT * FROM measurements ORDER BY measured_on, num, name;"
~~~


uv add psycopg[binary]