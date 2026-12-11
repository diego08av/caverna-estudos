CREATE UNIQUE INDEX subjects_owner ON subjects(id,user_id);
--> statement-breakpoint
CREATE TABLE syllabi(id TEXT PRIMARY KEY,user_id TEXT NOT NULL REFERENCES users(id),name TEXT NOT NULL CHECK(length(name) BETWEEN 1 AND 120),created INTEGER NOT NULL,UNIQUE(id,user_id));
--> statement-breakpoint
CREATE TABLE topics(id TEXT PRIMARY KEY,user_id TEXT NOT NULL REFERENCES users(id),syllabus_id TEXT NOT NULL,subject_id TEXT NOT NULL,title TEXT NOT NULL CHECK(length(title) BETWEEN 1 AND 200),status TEXT NOT NULL DEFAULT 'new' CHECK(status IN ('new','studying','review','done')),created INTEGER NOT NULL,UNIQUE(id,user_id,subject_id),FOREIGN KEY(syllabus_id,user_id) REFERENCES syllabi(id,user_id),FOREIGN KEY(subject_id,user_id) REFERENCES subjects(id,user_id));
--> statement-breakpoint
CREATE TABLE questions(id TEXT PRIMARY KEY,user_id TEXT NOT NULL REFERENCES users(id),subject_id TEXT NOT NULL,topic_id TEXT,category TEXT NOT NULL CHECK(length(category) BETWEEN 1 AND 200),statement TEXT NOT NULL CHECK(length(statement) BETWEEN 1 AND 12000),options TEXT NOT NULL DEFAULT '[]',answer TEXT NOT NULL CHECK(length(answer) BETWEEN 1 AND 4000),previous_answer TEXT NOT NULL DEFAULT '',explanation TEXT NOT NULL DEFAULT '',why_wrong TEXT NOT NULL DEFAULT '',reason TEXT NOT NULL CHECK(reason IN ('content','distraction','interpretation','forgot','time','other')),created INTEGER NOT NULL,updated INTEGER NOT NULL,UNIQUE(id,user_id),FOREIGN KEY(subject_id,user_id) REFERENCES subjects(id,user_id),FOREIGN KEY(topic_id,user_id,subject_id) REFERENCES topics(id,user_id,subject_id));
--> statement-breakpoint
CREATE TABLE attempts(id TEXT PRIMARY KEY,user_id TEXT NOT NULL REFERENCES users(id),question_id TEXT NOT NULL,response TEXT NOT NULL CHECK(length(response) BETWEEN 1 AND 4000),evaluation TEXT CHECK(evaluation IN ('correct','wrong','doubt')),created INTEGER NOT NULL,FOREIGN KEY(question_id,user_id) REFERENCES questions(id,user_id) ON DELETE CASCADE);
--> statement-breakpoint
CREATE TABLE reviews(id TEXT PRIMARY KEY,user_id TEXT NOT NULL REFERENCES users(id),question_id TEXT NOT NULL,date TEXT NOT NULL,completed INTEGER,created INTEGER NOT NULL,FOREIGN KEY(question_id,user_id) REFERENCES questions(id,user_id) ON DELETE CASCADE);
--> statement-breakpoint
CREATE UNIQUE INDEX review_one_pending ON reviews(question_id,user_id) WHERE completed IS NULL;
--> statement-breakpoint
CREATE INDEX topics_owner_syllabus ON topics(user_id,syllabus_id,subject_id);
--> statement-breakpoint
CREATE INDEX questions_owner_subject ON questions(user_id,subject_id,reason);
--> statement-breakpoint
CREATE INDEX reviews_owner_date ON reviews(user_id,date);
--> statement-breakpoint
CREATE INDEX attempts_owner_question ON attempts(user_id,question_id,created);
