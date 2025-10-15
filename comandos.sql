-- database: ./db.sqlite
DROP TABLE "certificates";

CREATE TABLE
  "users" (
    "id" INTEGER PRIMARY KEY,
    "name" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "email" TEXT NOT NULL COLLATE nocase UNIQUE,
    "created" TEXT DEFAULT current_timestamp
  ) STRICT;

INSERT INTO
  "users" ("name", "password", "email")
VALUES
  ('André', 'senha123', 'andre@email.com');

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

INSERT INTO
  "courses" ("slug", "title", "description", "aulas", "horas")
VALUES
  (
    'javascript-basico',
    'Javascript Básico',
    'Aprenda os fundamentos',
    20,
    5
  );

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
    -- slug único em relação ao curso
    UNIQUE ("slug", "course_id")
  ) STRICT;

INSERT INTO
  "lessons" (
    "course_id",
    "slug",
    "title",
    "materia",
    "materia_slug",
    "seconds",
    "video",
    "description",
    "lesson_order",
    "free"
  )
VALUES
  (
    1,
    'variaveis-let-const',
    'Varáveis: let e const',
    'Fundamentos',
    'fundamentos',
    480,
    'variaveis.mp4',
    'Entenda a diferença...',
    3,
    1
  );

CREATE TABLE
  "lessons_completed" (
    "user_id" INTEGER NOT NULL,
    "course_id" INTEGER NOT NULL,
    "lesson_id" INTEGER NOT NULL,
    "completed" TEXT DEFAULT current_timestamp,
    -- chave primaria composta
    PRIMARY KEY ("user_id", "course_id", "lesson_id"),
    FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE,
    FOREIGN KEY ("course_id") REFERENCES "courses" ("id"),
    FOREIGN KEY ("lesson_id") REFERENCES "lessons" ("id")
  ) STRICT;

INSERT INTO
  "lessons_completed" ("user_id", "course_id", "lesson_id")
VALUES
  (1, 1, 1);

CREATE TABLE
  "certificates" (
    "id" TEXT PRIMARY KEY,
    "user_id" INTEGER NOT NULL,
    "course_id" INTEGER NOT NULL,
    UNIQUE ("user_id", "course_id"),
    FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE,
    FOREIGN KEY ("course_id") REFERENCES "courses" ("id")
  ) STRICT;

INSERT INTO
  "certificates" ("id","user_id","course_id")
values
  ('a1b2c3',1,1);
