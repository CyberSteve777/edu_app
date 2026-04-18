BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "app_user_profile" DROP COLUMN "avatarUrl";
ALTER TABLE "app_user_profile" ADD COLUMN "surname" text;
ALTER TABLE "app_user_profile" ADD COLUMN "name" text;
ALTER TABLE "app_user_profile" ADD COLUMN "patronymic" text;
ALTER TABLE "app_user_profile" ADD COLUMN "statusText" text;
ALTER TABLE "app_user_profile" ADD COLUMN "themePreference" text;
ALTER TABLE "app_user_profile" ADD COLUMN "avatarBase64" text;
ALTER TABLE "app_user_profile" ADD COLUMN "accountEmail" text;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "course_enrollment" (
    "id" bigserial PRIMARY KEY,
    "userIdentifier" text NOT NULL,
    "courseId" bigint NOT NULL,
    "participationRole" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "course_enrollment_user_course_uidx" ON "course_enrollment" USING btree ("userIdentifier", "courseId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "registration_invite" (
    "id" bigserial PRIMARY KEY,
    "inviteCode" text NOT NULL,
    "surname" text NOT NULL,
    "name" text NOT NULL,
    "patronymic" text NOT NULL,
    "intendedRole" text NOT NULL,
    "statusText" text,
    "registeredEmail" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "registration_invite_code_uidx" ON "registration_invite" USING btree ("inviteCode");

--
-- Remove demo seed student profile if present.
--
DELETE FROM "student_profile" WHERE "fio" = 'Иван Петров';


--
-- MIGRATION VERSION FOR edu_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_app', '20260418042153784', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260418042153784', "timestamp" = now();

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
