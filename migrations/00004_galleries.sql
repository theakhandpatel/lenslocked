-- +goose Up
-- +goose StatementBegin
CREATE TABLE galleries(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INT REFERENCES users(id),
  title TEXT
);
-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
DROP TABLE galleries;
-- +goose StatementEnd
