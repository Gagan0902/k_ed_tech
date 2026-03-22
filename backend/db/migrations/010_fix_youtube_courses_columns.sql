-- Add missing columns to youtube_courses table
ALTER TABLE youtube_courses
ADD COLUMN quality_score DECIMAL(12, 6) NOT NULL DEFAULT 0.000000 AFTER ranking_score,
ADD COLUMN course_summary TEXT NULL AFTER quality_score,
ADD COLUMN skills_tags VARCHAR(500) NULL AFTER course_summary,
ADD COLUMN duration_seconds INT NOT NULL DEFAULT 0 AFTER playlist_items_json,
ADD COLUMN difficulty ENUM('Beginner', 'Intermediate', 'Advanced') NOT NULL DEFAULT 'Beginner' AFTER duration_seconds;
