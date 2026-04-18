BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "course_info" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "semester" text NOT NULL,
    "teacher" text NOT NULL,
    "schedule" text NOT NULL,
    "room" text NOT NULL,
    "credits" bigint NOT NULL,
    "imageUrl" text NOT NULL,
    "progress" double precision NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_profile" (
    "id" bigserial PRIMARY KEY,
    "userIdentifier" text NOT NULL,
    "fio" text NOT NULL,
    "groupName" text NOT NULL,
    "studentId" text NOT NULL,
    "program" text NOT NULL,
    "courseYear" bigint NOT NULL,
    "avgGrade5" double precision NOT NULL
);


--
-- MIGRATION VERSION FOR edu_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_app', '20260417164134148', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260417164134148', "timestamp" = now();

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
