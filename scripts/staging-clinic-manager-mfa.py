#!/usr/bin/env python3
"""Supervised first authenticator activation on JEEVIKA synthetic staging."""

import argparse
import base64
import getpass
import json
import secrets
import sys
import urllib.error
import urllib.parse
import urllib.request

ORIGIN = "https://jeevika-synthetic-staging.jeevika-health.workers.dev"
AUTH = "/auth"
MFA = AUTH + "/mfa/clinic-manager"


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        return None


OPENER = urllib.request.build_opener(NoRedirect())


def request(path, body=None, token=None):
    headers = {"Accept": "application/json", "Origin": ORIGIN}
    if body is not None:
        headers["Content-Type"] = "application/json"
    if token:
        headers["Authorization"] = "Bearer " + token
    req = urllib.request.Request(
        ORIGIN + "/api/v1" + path,
        data=json.dumps(body).encode() if body is not None else None,
        headers=headers,
    )
    try:
        with OPENER.open(req, timeout=35) as response:
            return json.load(response)
    except urllib.error.HTTPError as error:
        raise SystemExit(f"Staging rejected {path} with HTTP {error.code}.") from None
    except urllib.error.URLError:
        raise SystemExit("Could not reach the synthetic staging API.") from None


def approve(org):
    email = input("Hospital Admin email: ").strip()
    password = getpass.getpass("Hospital Admin password: ")
    challenge = request(AUTH + "/login", {"orgId": org, "email": email, "password": password})
    if challenge.get("mfaRequired") is not True:
        raise SystemExit("Hospital Admin authenticator verification is required.")
    code = getpass.getpass("Hospital Admin authenticator code: ").strip()
    verified = request(AUTH + "/mfa/verify", {"orgId": org, "challengeId": challenge["challengeId"], "code": code})
    token = verified["token"]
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


def enroll(org):
    email = input("Clinic manager email: ").strip().lower()
    password = getpass.getpass("Clinic manager password: ")
    grant = getpass.getpass("One-time grant from Hospital Admin: ").strip()
    secret = base64.b32encode(secrets.token_bytes(20)).decode()
    print("In your authenticator, add a time-based entry named JEEVIKA " + email + ".")
    print("Enter this private setup key:", secret)
    code = getpass.getpass("Current code from your authenticator: ").strip()
    reply = request(MFA + "/enroll", {
        "orgId": org, "email": email, "password": password, "grant": grant, "secret": secret, "code": code,
    })
    if reply.get("verified") is not True:
        raise SystemExit("Staging did not confirm activation.")
    print("Save these recovery codes in your private password manager.")
    print("\n".join(reply["recoveryCodes"]))
    print("Open " + ORIGIN + "/erp.html#/login and use a fresh authenticator code to sign in.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("approve", "enroll"))
    parser.add_argument("--org", default="demo")
    args = parser.parse_args()
    if not sys.stdin.isatty() or not sys.stdout.isatty():
        parser.error("run this command in a private interactive terminal")
    (approve if args.action == "approve" else enroll)(args.org)
