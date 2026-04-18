BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user_profile" (
    "id" bigserial PRIMARY KEY,
    "userIdentifier" text NOT NULL,
    "role" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user_profile_user_identifier_uidx" ON "app_user_profile" USING btree ("userIdentifier");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "course_quiz" (
    "id" bigserial PRIMARY KEY,
    "courseId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "body" text NOT NULL,
    "sortIndex" bigint NOT NULL
);

-- Indexes
CREATE INDEX "course_quiz_course_sort_idx" ON "course_quiz" USING btree ("courseId", "sortIndex");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "learning_material" (
    "id" bigserial PRIMARY KEY,
    "courseId" bigint NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "sortIndex" bigint NOT NULL
);

-- Indexes
CREATE INDEX "learning_material_course_sort_idx" ON "learning_material" USING btree ("courseId", "sortIndex");


--
-- MIGRATION VERSION FOR edu_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_app', '20260417202525750', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260417202525750', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
