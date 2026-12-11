CREATE TABLE weekly_subjects(id TEXT PRIMARY KEY,user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,weekday INTEGER NOT NULL CHECK(weekday BETWEEN 0 AND 6),subject_id TEXT NOT NULL,created INTEGER NOT NULL,UNIQUE(user_id,weekday,subject_id),FOREIGN KEY(subject_id,user_id) REFERENCES subjects(id,user_id) ON DELETE CASCADE);
--> statement-breakpoint
CREATE INDEX weekly_owner_day ON weekly_subjects(user_id,weekday,created);
--> statement-breakpoint
CREATE TABLE privacy_settings(user_id TEXT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,share_hours INTEGER NOT NULL DEFAULT 0 CHECK(share_hours IN (0,1)),show_others_hours INTEGER NOT NULL DEFAULT 0 CHECK(show_others_hours IN (0,1)));
