-- +goose Up
-- +goose StatementBegin
CREATE TABLE password_resets(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INT UNIQUE REFERENCES users (id) ON DELETE CASCADE,
  token_hash TEXT UNIQUE NOT NULL,
  expires_at DATETIME NOT NULL
);
-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin

DROP TABLE password_resets;
-- +goose StatementEnd
