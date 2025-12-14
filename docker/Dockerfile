FROM postgres:18.1-trixie

# 環境変数（docker-compose で上書きされる想定）
ENV LANG=ja_JP.UTF-8 \
    LANGUAGE=ja_JP:ja \
    LC_ALL=ja_JP.UTF-8

# 日本語ロケールを生成
RUN apt-get update \
    && apt-get install -y --no-install-recommends locales \
    && sed -i 's/# ja_JP.UTF-8 UTF-8/ja_JP.UTF-8 UTF-8/' /etc/locale.gen \
    && locale-gen ja_JP.UTF-8 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 初期化SQLやスクリプトを置くディレクトリ
# （必要なければこの COPY 行は削除してOK）
COPY docker-entrypoint-initdb.d/ /docker-entrypoint-initdb.d/

# デフォルトの Postgres ポート
EXPOSE 5432
