#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - Phone Lookup Module
# Author: Eliezer Carvalho

import phonenumbers
from phonenumbers import geocoder, carrier, timezone

R  = "\033[0m"
G  = "\033[92m"
C  = "\033[96m"
Y  = "\033[93m"
RE = "\033[91m"
DG = "\033[90m"

PROMPT = f"{G}[{C}PHONE (+55119...){G}]-->{R} "

def run():
    print(f"\n{C}[ PHONE LOOKUP ]{R}")
    print(f"{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}")
    print(f"{DG}Format: +CountryCode Number (ex: +5511999999999){R}\n")

    try:
        raw = input(PROMPT).strip()
    except (KeyboardInterrupt, EOFError):
        return

    try:
        parsed = phonenumbers.parse(raw)
    except phonenumbers.NumberParseException as e:
        print(f"\n{RE}[!] Invalid number: {e}{R}\n")
        input(f"{DG}Press ENTER to return...{R}")
        return

    valid   = phonenumbers.is_valid_number(parsed)
    possible = phonenumbers.is_possible_number(parsed)

    region   = geocoder.description_for_number(parsed, "en")
    operator = carrier.name_for_number(parsed, "en")
    tzones   = timezone.time_zones_for_number(parsed)
    fmt_intl = phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.INTERNATIONAL)
    fmt_e164 = phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.E164)

    print(f"\n{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}")
    print(f"  {C}Number (Intl)   :{R} {fmt_intl}")
    print(f"  {C}Number (E164)   :{R} {fmt_e164}")
    print(f"  {C}Valid           :{R} {G+'Yes' if valid else RE+'No'}{R}")
    print(f"  {C}Possible        :{R} {G+'Yes' if possible else Y+'Maybe not'}{R}")
    print(f"  {C}Region          :{R} {region or 'Unknown'}")
    print(f"  {C}Carrier         :{R} {operator or 'Unknown'}")
    print(f"  {C}Timezone(s)     :{R} {', '.join(tzones) or 'Unknown'}")
    print(f"{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}\n")

    input(f"{DG}Press ENTER to return...{R}")
