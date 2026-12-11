CREATE TABLE tasks (id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), subject_id TEXT NOT NULL REFERENCES subjects(id), title TEXT NOT NULL, date TEXT NOT NULL, time TEXT NOT NULL DEFAULT '', minutes INTEGER NOT NULL, notes TEXT NOT NULL DEFAULT '', done INTEGER NOT NULL DEFAULT 0, created INTEGER NOT NULL);
--> statement-breakpoint
CREATE INDEX tasks_user_date ON tasks(user_id,date);
