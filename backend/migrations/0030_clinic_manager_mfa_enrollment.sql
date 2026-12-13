CREATE TABLE IF NOT EXISTS clinic_manager_mfa_grants (
  org_id TEXT NOT NULL,
  clinic_id TEXT NOT NULL,
  manager_id TEXT NOT NULL,
  issued_by TEXT NOT NULL,
  grant_hash TEXT NOT NULL,
  issued_at TEXT NOT NULL,
  expires_at TEXT NOT NULL,
  consumed_at TEXT,
  PRIMARY KEY (org_id, manager_id),
  FOREIGN KEY (org_id, clinic_id, manager_id)
    REFERENCES staff_clinic_roles(org_id, clinic_id, user_id) ON DELETE CASCADE,
  FOREIGN KEY (org_id, issued_by) REFERENCES users(org_id, id)
);
