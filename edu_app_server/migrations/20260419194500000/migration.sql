BEGIN;

-- Align FK constraint names with Serverpod-generated names.
-- Older migration.sql used names like course_student_student_fk; models use course_student_fk_0.
-- verifyDatabaseIntegrity matches FKs by constraint name between live DB and target definition.

DO $body$
BEGIN
  -- course_student -> students
  IF EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_student' AND con.conname = 'course_student_student_fk'
  ) THEN
    IF EXISTS (
      SELECT 1 FROM pg_constraint con
      INNER JOIN pg_class rel ON rel.oid = con.conrelid
      INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
      WHERE nsp.nspname = 'public' AND rel.relname = 'course_student' AND con.conname = 'course_student_fk_0'
    ) THEN
      ALTER TABLE ONLY "course_student" DROP CONSTRAINT "course_student_fk_0";
    END IF;
    ALTER TABLE ONLY "course_student" RENAME CONSTRAINT "course_student_student_fk" TO "course_student_fk_0";
  ELSIF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_student' AND con.conname = 'course_student_fk_0'
  ) THEN
    ALTER TABLE ONLY "course_student"
      ADD CONSTRAINT "course_student_fk_0"
      FOREIGN KEY ("studentId") REFERENCES "students"("id")
      ON DELETE CASCADE ON UPDATE NO ACTION;
  END IF;

  -- course_student -> course_info
  IF EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_student' AND con.conname = 'course_student_course_fk'
  ) THEN
    IF EXISTS (
      SELECT 1 FROM pg_constraint con
      INNER JOIN pg_class rel ON rel.oid = con.conrelid
      INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
      WHERE nsp.nspname = 'public' AND rel.relname = 'course_student' AND con.conname = 'course_student_fk_1'
    ) THEN
      ALTER TABLE ONLY "course_student" DROP CONSTRAINT "course_student_fk_1";
    END IF;
    ALTER TABLE ONLY "course_student" RENAME CONSTRAINT "course_student_course_fk" TO "course_student_fk_1";
  ELSIF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_student' AND con.conname = 'course_student_fk_1'
  ) THEN
    ALTER TABLE ONLY "course_student"
      ADD CONSTRAINT "course_student_fk_1"
      FOREIGN KEY ("courseId") REFERENCES "course_info"("id")
      ON DELETE CASCADE ON UPDATE NO ACTION;
  END IF;

  -- course_teacher -> teachers
  IF EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_teacher' AND con.conname = 'course_teacher_teacher_fk'
  ) THEN
    IF EXISTS (
      SELECT 1 FROM pg_constraint con
      INNER JOIN pg_class rel ON rel.oid = con.conrelid
      INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
      WHERE nsp.nspname = 'public' AND rel.relname = 'course_teacher' AND con.conname = 'course_teacher_fk_0'
    ) THEN
      ALTER TABLE ONLY "course_teacher" DROP CONSTRAINT "course_teacher_fk_0";
    END IF;
    ALTER TABLE ONLY "course_teacher" RENAME CONSTRAINT "course_teacher_teacher_fk" TO "course_teacher_fk_0";
  ELSIF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_teacher' AND con.conname = 'course_teacher_fk_0'
  ) THEN
    ALTER TABLE ONLY "course_teacher"
      ADD CONSTRAINT "course_teacher_fk_0"
      FOREIGN KEY ("teacherId") REFERENCES "teachers"("id")
      ON DELETE CASCADE ON UPDATE NO ACTION;
  END IF;

  -- course_teacher -> course_info
  IF EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_teacher' AND con.conname = 'course_teacher_course_fk'
  ) THEN
    IF EXISTS (
      SELECT 1 FROM pg_constraint con
      INNER JOIN pg_class rel ON rel.oid = con.conrelid
      INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
      WHERE nsp.nspname = 'public' AND rel.relname = 'course_teacher' AND con.conname = 'course_teacher_fk_1'
    ) THEN
      ALTER TABLE ONLY "course_teacher" DROP CONSTRAINT "course_teacher_fk_1";
    END IF;
    ALTER TABLE ONLY "course_teacher" RENAME CONSTRAINT "course_teacher_course_fk" TO "course_teacher_fk_1";
  ELSIF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'course_teacher' AND con.conname = 'course_teacher_fk_1'
  ) THEN
    ALTER TABLE ONLY "course_teacher"
      ADD CONSTRAINT "course_teacher_fk_1"
      FOREIGN KEY ("courseId") REFERENCES "course_info"("id")
      ON DELETE CASCADE ON UPDATE NO ACTION;
  END IF;

  -- edu_groups.starostaStudentId -> students
  IF EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'edu_groups' AND con.conname = 'edu_groups_starostaStudentId_fk'
  ) THEN
    IF EXISTS (
      SELECT 1 FROM pg_constraint con
      INNER JOIN pg_class rel ON rel.oid = con.conrelid
      INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
      WHERE nsp.nspname = 'public' AND rel.relname = 'edu_groups' AND con.conname = 'edu_groups_fk_0'
    ) THEN
      ALTER TABLE ONLY "edu_groups" DROP CONSTRAINT "edu_groups_fk_0";
    END IF;
    ALTER TABLE ONLY "edu_groups" RENAME CONSTRAINT "edu_groups_starostaStudentId_fk" TO "edu_groups_fk_0";
  ELSIF NOT EXISTS (
    SELECT 1 FROM pg_constraint con
    INNER JOIN pg_class rel ON rel.oid = con.conrelid
    INNER JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public' AND rel.relname = 'edu_groups' AND con.conname = 'edu_groups_fk_0'
  ) THEN
    ALTER TABLE ONLY "edu_groups"
      ADD CONSTRAINT "edu_groups_fk_0"
      FOREIGN KEY ("starostaStudentId") REFERENCES "students"("id")
      ON DELETE SET NULL ON UPDATE NO ACTION;
  END IF;
END
$body$;

--
-- MIGRATION VERSION FOR edu_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_app', '20260419194500000', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260419194500000', "timestamp" = now();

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
