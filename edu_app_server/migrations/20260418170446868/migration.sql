BEGIN;

--
-- New LMS / file tables (create before dropping legacy enrollment).
--
CREATE TABLE "edu_groups" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "starostaStudentId" bigint
);

CREATE TABLE "students" (
    "id" bigserial PRIMARY KEY,
    "userIdentifier" text NOT NULL,
    "groupId" bigint,
    "statusText" text
);

CREATE UNIQUE INDEX "students_user_uidx" ON "students" USING btree ("userIdentifier");

CREATE TABLE "teachers" (
    "id" bigserial PRIMARY KEY,
    "userIdentifier" text NOT NULL,
    "statusText" text
);

CREATE UNIQUE INDEX "teachers_user_uidx" ON "teachers" USING btree ("userIdentifier");

ALTER TABLE "edu_groups"
    ADD CONSTRAINT "edu_groups_starostaStudentId_fk"
    FOREIGN KEY ("starostaStudentId") REFERENCES "students"("id") ON DELETE SET NULL;

CREATE TABLE "course_student" (
    "id" bigserial PRIMARY KEY,
    "studentId" bigint NOT NULL,
    "courseId" bigint NOT NULL,
    CONSTRAINT "course_student_student_fk" FOREIGN KEY ("studentId") REFERENCES "students"("id") ON DELETE CASCADE,
    CONSTRAINT "course_student_course_fk" FOREIGN KEY ("courseId") REFERENCES "course_info"("id") ON DELETE CASCADE
);

CREATE UNIQUE INDEX "course_student_student_course_uidx" ON "course_student" USING btree ("studentId", "courseId");

CREATE TABLE "course_teacher" (
    "id" bigserial PRIMARY KEY,
    "teacherId" bigint NOT NULL,
    "courseId" bigint NOT NULL,
    CONSTRAINT "course_teacher_teacher_fk" FOREIGN KEY ("teacherId") REFERENCES "teachers"("id") ON DELETE CASCADE,
    CONSTRAINT "course_teacher_course_fk" FOREIGN KEY ("courseId") REFERENCES "course_info"("id") ON DELETE CASCADE
);

CREATE UNIQUE INDEX "course_teacher_teacher_course_uidx" ON "course_teacher" USING btree ("teacherId", "courseId");

CREATE TABLE "stored_file" (
    "id" bigserial PRIMARY KEY,
    "storageKey" text NOT NULL,
    "originalName" text NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "ownerUserIdentifier" text,
    "relatedCourseId" bigint,
    "fileKind" text NOT NULL
);

CREATE UNIQUE INDEX "stored_file_storage_key_uidx" ON "stored_file" USING btree ("storageKey");

CREATE TABLE "junior_admin" (
    "id" bigserial PRIMARY KEY,
    "username" text NOT NULL,
    "passwordHash" text NOT NULL
);

CREATE UNIQUE INDEX "junior_admin_username_uidx" ON "junior_admin" USING btree ("username");

--
-- Seed students/teachers from existing profiles (before dropping columns).
--
INSERT INTO "students" ("userIdentifier", "groupId", "statusText")
SELECT p."userIdentifier", NULL, p."statusText"
FROM "app_user_profile" p
WHERE p."role" = 'student'
AND NOT EXISTS (SELECT 1 FROM "students" s WHERE s."userIdentifier" = p."userIdentifier");

INSERT INTO "teachers" ("userIdentifier", "statusText")
SELECT p."userIdentifier", p."statusText"
FROM "app_user_profile" p
WHERE p."role" = 'teacher'
AND NOT EXISTS (SELECT 1 FROM "teachers" t WHERE t."userIdentifier" = p."userIdentifier");

--
-- Migrate course_enrollment into course_student / course_teacher (if legacy table exists).
--
DO $migrate$
BEGIN
  IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'course_enrollment') THEN
    INSERT INTO "course_student" ("studentId", "courseId")
    SELECT s."id", ce."courseId"
    FROM "course_enrollment" ce
    JOIN "students" s ON s."userIdentifier" = ce."userIdentifier"
    WHERE ce."participationRole" = 'student'
    AND NOT EXISTS (
      SELECT 1 FROM "course_student" x WHERE x."studentId" = s."id" AND x."courseId" = ce."courseId"
    );

    INSERT INTO "course_teacher" ("teacherId", "courseId")
    SELECT t."id", ce."courseId"
    FROM "course_enrollment" ce
    JOIN "teachers" t ON t."userIdentifier" = ce."userIdentifier"
    WHERE ce."participationRole" = 'teacher'
    AND NOT EXISTS (
      SELECT 1 FROM "course_teacher" y WHERE y."teacherId" = t."id" AND y."courseId" = ce."courseId"
    );

    DROP TABLE "course_enrollment" CASCADE;
  END IF;
END
$migrate$;

ALTER TABLE "app_user_profile" DROP COLUMN IF EXISTS "statusText";
ALTER TABLE "app_user_profile" DROP COLUMN IF EXISTS "avatarBase64";
ALTER TABLE "app_user_profile" ADD COLUMN IF NOT EXISTS "avatarStorageKey" text;

--
-- MIGRATION VERSION FOR edu_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_app', '20260418170446868', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260418170446868', "timestamp" = now();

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
