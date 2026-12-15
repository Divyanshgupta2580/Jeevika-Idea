#!/usr/bin/env python3
"""Supervised first authenticator activation on JEEVIKA synthetic staging."""

import argparse
import base64
import getpass
import json
import secrets
import subprocess
import sys

ORIGIN = "https://jeevika-synthetic-staging.jeevika-health.workers.dev"
AUTH = "/auth"
MFA = AUTH + "/mfa/clinic-manager"


def request(path, body=None, token=None):
    headers = {"Accept": "application/json", "Origin": ORIGIN}
    if body is not None:
        headers["Content-Type"] = "application/json"
    if token:
        headers["Authorization"] = "Bearer " + token
    # Send the authorization and body through stdin, away from process arguments.
    config = [f'header = {json.dumps(f"{key}: {value}")}' for key, value in headers.items()]
    if body is not None:
        config.append("data-binary = " + json.dumps(json.dumps(body, ensure_ascii=False), ensure_ascii=False))
    try:
        response = subprocess.run(
            ["curl", "--disable", "--config", "-", "--proto", "=https", "--silent",
             "--max-time", "35", "--write-out", "\n%{http_code}", ORIGIN + "/api/v1" + path],
            input="\n".join(config) + "\n", text=True, capture_output=True, timeout=40, check=True,
        )
    except (OSError, subprocess.SubprocessError):
        raise SystemExit("Could not reach the synthetic staging API.") from None
    payload, _, status = response.stdout.rpartition("\n")
    if status not in ("200", "201"):
        raise SystemExit(f"Staging rejected {path} with HTTP {status}.")
    return json.loads(payload)


def authenticate(org, role_label):
    email = input(role_label + " email: ").strip()
    password = getpass.getpass(role_label + " password: ")
    challenge = request(AUTH + "/login", {"orgId": org, "email": email, "password": password})
    if challenge.get("mfaRequired") is not True:
        raise SystemExit(role_label + " authenticator verification is required.")
    code = getpass.getpass(role_label + " authenticator code: ").strip()
    verified = request(AUTH + "/mfa/verify", {"orgId": org, "challengeId": challenge["challengeId"], "code": code})
    return verified["token"]


def approve(org):
    token = authenticate(org, "Hospital Admin")
    try:
        clinic_code = input("Clinic code or ID from HQ: ").strip()
        manager = input("New clinic manager email: ").strip().lower()
        fleet = request("/clinical/command/hq/fleet", token=token)
        clinic = next((item for item in fleet["clinics"] if clinic_code in (item["code"], item["id"])
                       and manager == item["managerEmail"]), None)
        if not clinic:
            raise SystemExit("No matching clinic and manager in this organization.")
        created = request(MFA + "/grants", {"clinicId": clinic["id"], "email": manager}, token)
        print("Deliver this one-time grant privately to the verified manager.")
        print("Expires at", created["expiresAt"])
        print(created["grant"])
    finally:
        request(AUTH + "/logout", {}, token)


def reissue(org):
    token = authenticate(org, "Super Admin")
    try:
        slug = input("Hospital organization slug: ").strip()
        email = input("Initial Hospital Admin email: ").strip().lower()
        replacement = request("/platform/organizations/activation/reissue", {
            "slug": slug, "email": email,
        }, token)
        print("Deliver this replacement privately to the verified administrator.")
        print("Organization", replacement["orgId"])
        print("Expires at", replacement["expiresAt"])
        print(replacement["grant"])
    finally:
        request(AUTH + "/logout", {}, token)


def enroll(org, hospital=False):
    role_label = "Initial Hospital Admin" if hospital else "Clinic manager"
    email = input(role_label + " email: ").strip().lower()
    password = getpass.getpass(role_label + " password: ")
    grant = getpass.getpass("One-time activation grant: ").strip()
    secret = base64.b32encode(secrets.token_bytes(20)).decode()
    print("In your authenticator, add a time-based entry named JEEVIKA " + email + ".")
    print("Enter this private setup key:", secret)
    code = getpass.getpass("Current code from your authenticator: ").strip()
    path = "/platform/organizations/activate" if hospital else MFA + "/enroll"
    reply = request(path, {
        "orgId": org, "email": email, "password": password, "grant": grant, "secret": secret, "code": code,
    })
    if reply.get("verified") is not True:
        raise SystemExit("Staging did not confirm activation.")
    print("Save these recovery codes in your private password manager.")
    print("\n".join(reply["recoveryCodes"]))
    print("Open " + ORIGIN + "/erp.html#/login?org=" + org + " and use a fresh authenticator code to sign in.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("approve", "enroll", "reissue"))
    parser.add_argument("--org", default="demo")
    parser.add_argument("--hospital", action="store_true", help="activate an initial hospital administrator")
    args = parser.parse_args()
    if not sys.stdin.isatty() or not sys.stdout.isatty():
        parser.error("run this command in a private interactive terminal")
    if args.hospital and args.action != "enroll":
        parser.error("--hospital is for enrollment. Use reissue to replace a hospital grant.")
    if args.action == "approve":
        approve(args.org)
    elif args.action == "reissue":
        reissue(args.org)
    else:
        enroll(args.org, args.hospital)
