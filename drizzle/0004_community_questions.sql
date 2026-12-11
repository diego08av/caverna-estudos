CREATE TABLE community_questions(id TEXT PRIMARY KEY,author_id TEXT NOT NULL REFERENCES users(id),source_question_id TEXT UNIQUE,subject TEXT NOT NULL,category TEXT NOT NULL,statement TEXT NOT NULL,options TEXT NOT NULL DEFAULT '[]',answer TEXT NOT NULL,created INTEGER NOT NULL,updated INTEGER NOT NULL,FOREIGN KEY(source_question_id,author_id) REFERENCES questions(id,user_id) ON DELETE CASCADE);
--> statement-breakpoint
CREATE INDEX community_subject_created ON community_questions(subject,created);
--> statement-breakpoint
CREATE INDEX community_author ON community_questions(author_id);
--> statement-breakpoint
CREATE TABLE community_attempts(id TEXT PRIMARY KEY,user_id TEXT NOT NULL REFERENCES users(id),question_id TEXT NOT NULL REFERENCES community_questions(id) ON DELETE CASCADE,response TEXT NOT NULL,answer_snapshot TEXT NOT NULL,evaluation TEXT CHECK(evaluation IN ('correct','wrong','doubt')),created INTEGER NOT NULL);
--> statement-breakpoint
CREATE INDEX community_attempts_owner ON community_attempts(user_id,question_id,created);
