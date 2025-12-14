-- 03_schema.sql
\connect app_db;

CREATE TABLE IF NOT EXISTS measurements (
  id           BIGSERIAL PRIMARY KEY,
  measured_on  DATE        NOT NULL,
  num          INTEGER     NOT NULL,
  name         TEXT        NOT NULL,
  value        NUMERIC(12,3) NOT NULL,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 再投入しても重複しないように（用途に応じて列を変えてOK）
CREATE UNIQUE INDEX IF NOT EXISTS ux_measurements_key
  ON measurements (measured_on, num, name);

-- よく検索するなら（任意）
CREATE INDEX IF NOT EXISTS ix_measurements_date
  ON measurements (measured_on);
