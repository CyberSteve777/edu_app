BEGIN;

-- FK creation/rename for course_student, course_teacher, edu_groups is handled in
-- migration 20260419194500000 (legacy constraint names from 20260418170446868 vs Serverpod names).

--
-- MIGRATION VERSION FOR edu_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_app', '20260418183052869', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260418183052869', "timestamp" = now();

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
