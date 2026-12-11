CREATE TABLE question_practice (
 id TEXT PRIMARY KEY,
 user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 subject_id TEXT NOT NULL,
 topic TEXT NOT NULL CHECK(length(topic) BETWEEN 1 AND 200),
 date TEXT NOT NULL,
 total INTEGER NOT NULL CHECK(total BETWEEN 1 AND 100000),
 correct INTEGER NOT NULL CHECK(correct BETWEEN 0 AND total),
 created INTEGER NOT NULL,
 FOREIGN KEY(subject_id,user_id) REFERENCES subjects(id,user_id) ON DELETE CASCADE
);
--> statement-breakpoint
CREATE INDEX practice_owner_subject ON question_practice(user_id,subject_id,date);
