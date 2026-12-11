CREATE TABLE users (id TEXT PRIMARY KEY, username TEXT NOT NULL COLLATE NOCASE UNIQUE, email TEXT NOT NULL COLLATE NOCASE UNIQUE, name TEXT NOT NULL, salt TEXT NOT NULL, password TEXT NOT NULL, goals TEXT NOT NULL DEFAULT '{"daily":2,"weekly":12}');
--> statement-breakpoint
CREATE TABLE tokens (token TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), expires INTEGER NOT NULL);
--> statement-breakpoint
CREATE TABLE subjects (id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), name TEXT NOT NULL, icon INTEGER NOT NULL, color TEXT NOT NULL, goal REAL NOT NULL);
--> statement-breakpoint
CREATE TABLE results (id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), name TEXT NOT NULL, exam TEXT NOT NULL, date TEXT NOT NULL, answer_key TEXT NOT NULL, answers TEXT NOT NULL, correct INTEGER NOT NULL, total INTEGER NOT NULL, created INTEGER NOT NULL);
--> statement-breakpoint
CREATE TABLE sessions (id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), subject_id TEXT NOT NULL, date TEXT NOT NULL, seconds INTEGER NOT NULL);
--> statement-breakpoint
CREATE INDEX result_rank ON results(date, correct, total);
--> statement-breakpoint
CREATE INDEX session_rank ON sessions(date,user_id);
--> statement-breakpoint
CREATE INDEX subjects_user ON subjects(user_id);
--> statement-breakpoint
CREATE TABLE auth_limits (id TEXT PRIMARY KEY, count INTEGER NOT NULL, expires INTEGER NOT NULL);
