-- name: CreateUser :one
INSERT INTO users (id, email, name, password_digest)
VALUES (?, ?, ?, ?)
RETURNING *;

-- name: GetUserByEmail :one
SELECT * FROM users WHERE email = ?;

-- name: GetUserByID :one
SELECT * FROM users WHERE id = ?;

-- name: UpdateUserPassword :exec
UPDATE users
SET password_digest = ?, updated_at = CURRENT_TIMESTAMP
WHERE id = ?;
