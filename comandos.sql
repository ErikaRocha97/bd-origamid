-- database: ./db.sqlite
CREATE TABLE
  "users" (
    "id" INTEGER PRIMARY KEY,
    "name" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "email" TEXT NOT NULL COLLATE nocase UNIQUE,
    "created" TEXT DEFAULT current_timestamp
  ) STRICT;

CREATE TABLE
  "courses" (
    "id" INTEGER PRIMARY KEY,
    "slug" TEXT NOT NULL COLLATE nocase UNIQUE,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "aulas" INTEGER NOT NULL,
    "horas" INTEGER NOT NULL,
    "created" TEXT DEFAULT current_timestamp
  ) STRICT;

CREATE TABLE
  "lessons" (
    "id" INTEGER PRIMARY KEY,
    "course_id" INTEGER NOT NULL,
    "slug" TEXT NOT NULL COLLATE nocase,
    "title" TEXT NOT NULL,
    "materia" TEXT NOT NULL,
    "materia_slug" TEXT NOT NULL,
    "seconds" INTEGER NOT NULL,
    "video" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "lesson_order" INTEGER NOT NULL,
    "free" INTEGER NOT NULL DEFAULT 0 CHECK ("free" IN (0, 1)),
    "created" TEXT DEFAULT current_timestamp,
    FOREIGN KEY ("course_id") REFERENCES "courses" ("id"),
    UNIQUE ("slug", "course_id")
  ) STRICT;

CREATE TABLE
  "lessons_completed" (
    "user_id" INTEGER NOT NULL,
    "course_id" INTEGER NOT NULL,
    "lesson_id" INTEGER NOT NULL,
    "completed" TEXT DEFAULT current_timestamp,
    PRIMARY KEY ("user_id", "course_id", "lesson_id"),
    FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE,
    FOREIGN KEY ("course_id") REFERENCES "course" ("id"),
    FOREIGN KEY ("lesson_id") REFERENCES "lessons" ("id")
  ) STRICT;

CREATE TABLE
  "certificates" (
    "id" TEXT PRIMARY KEY,
    "user_id" INTEGER NOT NULL,
    "course_id" INTEGER NOT NULL,
    "completed" TEXT NOT NULL DEFAULT current_timestamp,
    FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE,
    FOREIGN KEY ("course_id") REFERENCES "course" ("id")
  ) STRICT;
