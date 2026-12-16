BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_plan" (
    "id" bigserial PRIMARY KEY,
    "patientId" text NOT NULL,
    "rxId" text NOT NULL,
    "doctorName" text NOT NULL,
    "specialty" text NOT NULL,
    "hospital" text NOT NULL,
    "opdRoom" text NOT NULL,
    "prescriptionDate" text NOT NULL,
    "validTillDate" text NOT NULL,
    "dietRestrictions" json NOT NULL,
    "hydrationTarget" text NOT NULL,
    "followUpDate" text NOT NULL,
    "doctorNotes" text NOT NULL,
    "streakDays" bigint NOT NULL,
    "morningAlarm" text NOT NULL,
    "afternoonAlarm" text NOT NULL,
    "nightAlarm" text NOT NULL,
    "soundAlerts" boolean NOT NULL,
    "vibrationAlerts" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "care_plan_patient_id_idx" ON "care_plan" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "her_cycle" (
    "id" bigserial PRIMARY KEY,
    "cycleKey" text NOT NULL,
    "patientId" text NOT NULL,
    "startDate" text NOT NULL,
    "endDate" text,
    "cycleLengthDays" bigint,
    "periodLengthDays" bigint,
    "flowIntensity" text NOT NULL,
    "crampsSeverity" bigint NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "her_cycle_key_idx" ON "her_cycle" USING btree ("cycleKey");
CREATE INDEX "her_cycle_patient_id_idx" ON "her_cycle" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "her_doctor_summary" (
    "id" bigserial PRIMARY KEY,
    "summaryKey" text NOT NULL,
    "patientId" text NOT NULL,
    "generatedAt" text NOT NULL,
    "status" text NOT NULL,
    "periodSummary" text NOT NULL,
    "cycleRegularity" text NOT NULL,
    "redFlags" json NOT NULL,
    "clinicalNotes" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "her_summary_key_idx" ON "her_doctor_summary" USING btree ("summaryKey");
CREATE INDEX "her_summary_patient_id_idx" ON "her_doctor_summary" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "her_profile" (
    "id" bigserial PRIMARY KEY,
    "patientId" text NOT NULL,
    "yearOfBirth" bigint NOT NULL,
    "menarcheAge" bigint,
    "isPregnantOrLactating" boolean NOT NULL,
    "hormonalContraception" boolean NOT NULL,
    "dietPreference" text NOT NULL,
    "knownConditions" json NOT NULL,
    "mobilityRestrictions" json NOT NULL,
    "allergies" json NOT NULL,
    "lifestyleGoals" json NOT NULL,
    "lastPeriodStartDate" text,
    "typicalCycleDays" bigint NOT NULL,
    "typicalPeriodDays" bigint NOT NULL,
    "cycleRegularity" text NOT NULL,
    "primaryGoal" text NOT NULL,
    "pcodSymptoms" json NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "her_profile_patient_id_idx" ON "her_profile" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "her_symptom" (
    "id" bigserial PRIMARY KEY,
    "symptomKey" text NOT NULL,
    "patientId" text NOT NULL,
    "date" text NOT NULL,
    "symptomType" text NOT NULL,
    "severity" bigint NOT NULL,
    "notes" text,
    "flagged" boolean NOT NULL,
    "flagReason" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "her_symptom_key_idx" ON "her_symptom" USING btree ("symptomKey");
CREATE INDEX "her_symptom_patient_id_idx" ON "her_symptom" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "medication_schedule" (
    "id" bigserial PRIMARY KEY,
    "itemKey" text NOT NULL,
    "patientId" text NOT NULL,
    "prescriptionId" text NOT NULL,
    "name" text NOT NULL,
    "dosageForm" text NOT NULL,
    "strength" text NOT NULL,
    "timeSlot" text NOT NULL,
    "scheduledTime" text NOT NULL,
    "instructions" text NOT NULL,
    "isTaken" boolean NOT NULL,
    "reminderEnabled" boolean NOT NULL,
    "takenAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "med_schedule_item_key_idx" ON "medication_schedule" USING btree ("itemKey");
CREATE INDEX "med_schedule_patient_id_idx" ON "medication_schedule" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "patient_account" (
    "id" bigserial PRIMARY KEY,
    "patientId" text NOT NULL,
    "name" text NOT NULL,
    "phone" text NOT NULL,
    "email" text,
    "abhaNumber" text,
    "passwordHash" text NOT NULL,
    "onboardingComplete" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "patient_account_patient_id_idx" ON "patient_account" USING btree ("patientId");
CREATE INDEX "patient_account_phone_idx" ON "patient_account" USING btree ("phone");
CREATE INDEX "patient_account_email_idx" ON "patient_account" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "patient_profile" (
    "id" bigserial PRIMARY KEY,
    "patientId" text NOT NULL,
    "name" text NOT NULL,
    "phone" text NOT NULL,
    "email" text,
    "dob" text NOT NULL,
    "sex" text NOT NULL,
    "bloodGroup" text,
    "heightCm" double precision,
    "weightKg" double precision,
    "waistCircumferenceCm" double precision,
    "abhaNumber" text,
    "emergencyContact" text,
    "address" text,
    "chronicConditions" json NOT NULL,
    "allergies" json NOT NULL,
    "medications" json NOT NULL,
    "primaryDosha" text NOT NULL,
    "secondaryDosha" text NOT NULL,
    "prakritiSummary" text NOT NULL,
    "agniType" text NOT NULL,
    "dietPreference" text NOT NULL,
    "sleepHours" double precision NOT NULL,
    "stressLevel" bigint NOT NULL,
    "primaryFocus" text NOT NULL,
    "themeMode" text NOT NULL,
    "language" text NOT NULL,
    "onboardingComplete" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "patient_profile_patient_id_idx" ON "patient_profile" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "patient_session_token" (
    "id" bigserial PRIMARY KEY,
    "tokenHash" text NOT NULL,
    "patientId" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "patient_session_token_hash_idx" ON "patient_session_token" USING btree ("tokenHash");
CREATE INDEX "patient_session_patient_id_idx" ON "patient_session_token" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "triage_encounter" (
    "id" bigserial PRIMARY KEY,
    "encounterKey" text NOT NULL,
    "patientId" text NOT NULL,
    "patientName" text NOT NULL,
    "chiefComplaint" text NOT NULL,
    "systemType" text NOT NULL,
    "triageTier" text NOT NULL,
    "redFlagTriggered" boolean NOT NULL,
    "triggerSymptoms" json NOT NULL,
    "tokenNumber" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "triage_encounter_key_idx" ON "triage_encounter" USING btree ("encounterKey");
CREATE INDEX "triage_encounter_patient_id_idx" ON "triage_encounter" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "vitalis_checkin" (
    "id" bigserial PRIMARY KEY,
    "patientId" text NOT NULL,
    "weeklyActivityMinutes" double precision NOT NULL,
    "weeklyStrengthSessions" bigint NOT NULL,
    "averageSleepHours" double precision NOT NULL,
    "activityAdherencePercent" double precision NOT NULL,
    "fatigueRating" bigint NOT NULL,
    "symptomsDuringExercise" boolean NOT NULL,
    "hpiScore" bigint NOT NULL,
    "recordedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "vitalis_checkin_patient_id_idx" ON "vitalis_checkin" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "vitalis_profile" (
    "id" bigserial PRIMARY KEY,
    "patientId" text NOT NULL,
    "yearOfBirth" bigint NOT NULL,
    "sex" text NOT NULL,
    "heightCm" double precision,
    "weightKg" double precision,
    "waistCircumferenceCm" double precision,
    "diagnosedConditions" json NOT NULL,
    "medications" json NOT NULL,
    "allergies" json NOT NULL,
    "dietPreference" text NOT NULL,
    "activityLimitations" json NOT NULL,
    "goals" json NOT NULL,
    "smokingStatus" text NOT NULL,
    "alcoholIntake" text NOT NULL,
    "clinicianRestrictedExertion" boolean NOT NULL,
    "onboardingVersion" text NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "vitalis_profile_patient_id_idx" ON "vitalis_profile" USING btree ("patientId");


--
-- MIGRATION VERSION FOR jeevika
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('jeevika', '20261216134442440', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216134442440', "timestamp" = now();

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
