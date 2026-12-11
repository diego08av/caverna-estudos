ALTER TABLE results ADD COLUMN method TEXT NOT NULL DEFAULT 'key' CHECK(method IN ('key','quick'));
--> statement-breakpoint
ALTER TABLE results ADD COLUMN score_value REAL;
--> statement-breakpoint
ALTER TABLE results ADD COLUMN score_max REAL;
--> statement-breakpoint
ALTER TABLE results ADD COLUMN notes TEXT NOT NULL DEFAULT '';
