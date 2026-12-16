BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "code_reviews" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "language" text NOT NULL,
    "originalCode" text NOT NULL,
    "summary" text NOT NULL,
    "bugsAndRisks" text NOT NULL,
    "timeComplexity" text NOT NULL,
    "refactoredCode" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR devpulse_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('devpulse_ai', '20261216093057142-code_reviews', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216093057142-code_reviews', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
