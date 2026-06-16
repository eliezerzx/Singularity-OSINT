#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - Phone Lookup Module
# Author: Eliezer Carvalho
# License: GNU General Public License v1.0

import phonenumbers
from phonenumbers import geocoder, carrier, timezone
import os
from datetime import datetime
from Core.Support import Config

R  = "\033[0m"
G  = "\033[92m"
C  = "\033[96m"
W  = "\033[97m"
M  = "\033[95m"
Y  = "\033[93m"
RE = "\033[91m"
DG = "\033[90m"

PROMPT = f"\n{G}[{M}#{G}SINGULARITYOSINT{M}#{G}]{M}-->{R} "


def _save_log(data):
    try:
        os.makedirs("Logs", exist_ok=True)
        ts   = datetime.now().strftime("%Y%m%d_%H%M%S")
        num  = data["e164"].replace("+", "").replace(" ", "")
        path = f"Logs/phone_{num}_{ts}.txt"
        with open(path, "w", encoding="utf-8") as f:
            f.write("SingularityOSINT — Phone Lookup\n")
            f.write(f"Date: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write("=" * 40 + "\n\n")
            for k, v in data.items():
                f.write(f"{k:<16}: {v}\n")
        print(f"\n  {G}[+]{R} Log saved: {C}{path}{R}")
    except Exception as e:
        print(f"\n  {Y}[!]{R} Could not save log: {e}")


def run():
    print(f"\n{DG}  ╔{'═'*52}╗{R}")
    print(f"{DG}  ║{R}{C}{'  PHONE LOOKUP':^52}{R}{DG}║{R}")
    print(f"{DG}  ╚{'═'*52}╝{R}")
    print(f"\n  {DG}Format: +CountryCode Number{R}")
    print(f"  {DG}Example: +5511999999999  /  +14155552671{R}")

    try:
        raw = input(PROMPT).strip()
    except (KeyboardInterrupt, EOFError):
        return

    if not raw:
        print(f"\n  {Y}[!]{W} Input cannot be empty.{R}")
        input(f"\n{DG}  Press ENTER to return...{R}")
        return

    # Adiciona + se o usuário esquecer
    if not raw.startswith("+"):
        raw = "+" + raw

    try:
        parsed = phonenumbers.parse(raw)
    except phonenumbers.NumberParseException as e:
        print(f"\n  {RE}[!]{W} Invalid number: {e}{R}")
        input(f"\n{DG}  Press ENTER to return...{R}")
        return

    valid    = phonenumbers.is_valid_number(parsed)
    possible = phonenumbers.is_possible_number(parsed)

    region   = geocoder.description_for_number(parsed, "en") or "Unknown"
    operator = carrier.name_for_number(parsed, "en")         or "Unknown"
    tzones   = timezone.time_zones_for_number(parsed)
    fmt_intl = phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.INTERNATIONAL)
    fmt_nat  = phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.NATIONAL)
    fmt_e164 = phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.E164)
    num_type = phonenumbers.number_type(parsed)

    TYPE_MAP = {
        0: "Fixed Line",
        1: "Mobile",
        2: "Fixed or Mobile",
        3: "Toll Free",
        4: "Premium Rate",
        5: "Shared Cost",
        6: "VoIP",
        7: "Personal",
        8: "Pager",
        9: "UAN",
        10: "Voicemail",
        -1: "Unknown",
    }

    data = {
        "International" : fmt_intl,
        "National"      : fmt_nat,
        "E164"          : fmt_e164,
        "Country Code"  : f"+{parsed.country_code}",
        "Number"        : str(parsed.national_number),
        "Valid"         : "Yes" if valid else "No",
        "Possible"      : "Yes" if possible else "No",
        "Type"          : TYPE_MAP.get(num_type, "Unknown"),
        "Region"        : region,
        "Carrier"       : operator,
        "Timezone(s)"   : ", ".join(tzones) if tzones else "Unknown",
    }

    print(f"\n{DG}  {'─'*52}{R}\n")
    for label, value in data.items():
        if label == "Valid":
            color = G if value == "Yes" else RE
            print(f"  {C}{label:<16}{R}: {color}{value}{R}")
        elif label == "Possible":
            color = G if value == "Yes" else Y
            print(f"  {C}{label:<16}{R}: {color}{value}{R}")
        else:
            print(f"  {C}{label:<16}{R}: {W}{value}{R}")

    print(f"\n{DG}  {'─'*52}{R}")

    if valid and Config.get("Settings", "Log_Session", fallback="True") == "True":
        _save_log(data)

    input(f"\n{DG}  Press ENTER to return...{R}")
