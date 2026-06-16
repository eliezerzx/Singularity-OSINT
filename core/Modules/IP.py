#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - IP / GeoLocation Module
# Author: Eliezer Carvalho

import requests
import socket

R  = "\033[0m"
G  = "\033[92m"
C  = "\033[96m"
Y  = "\033[93m"
RE = "\033[91m"
DG = "\033[90m"

PROMPT = f"{G}[{C}IP / Hostname{G}]-->{R} "

def run():
    print(f"\n{C}[ IP / GEOLOCATION ]{R}")
    print(f"{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}")
    print(f"{DG}Enter an IP address or hostname{R}\n")

    try:
        target = input(PROMPT).strip()
    except (KeyboardInterrupt, EOFError):
        return

    if not target:
        return

    # Resolve hostname → IP
    try:
        ip = socket.gethostbyname(target)
    except socket.gaierror:
        ip = target  # assume it's already an IP

    print(f"\n{W if False else ''}Querying: {G}{ip}{R}\n")

    try:
        r = requests.get(f"http://ip-api.com/json/{ip}?fields=66846719", timeout=8)
        d = r.json()
    except Exception as e:
        print(f"{RE}[!] Request error: {e}{R}\n")
        input(f"{DG}Press ENTER to return...{R}")
        return

    if d.get("status") == "fail":
        print(f"{RE}[!] {d.get('message', 'Unknown error')}{R}\n")
        input(f"{DG}Press ENTER to return...{R}")
        return

    fields = [
        ("IP",           d.get("query")),
        ("Hostname",     d.get("reverse") or "N/A"),
        ("Country",      f"{d.get('country')} ({d.get('countryCode')})"),
        ("Region",       d.get("regionName")),
        ("City",         d.get("city")),
        ("ZIP",          d.get("zip") or "N/A"),
        ("Latitude",     d.get("lat")),
        ("Longitude",    d.get("lon")),
        ("Timezone",     d.get("timezone")),
        ("ISP",          d.get("isp")),
        ("Organization", d.get("org")),
        ("AS",           d.get("as")),
        ("Mobile",       "Yes" if d.get("mobile") else "No"),
        ("Proxy/VPN",    "Yes" if d.get("proxy") else "No"),
        ("Hosting",      "Yes" if d.get("hosting") else "No"),
    ]

    print(f"{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}")
    for label, value in fields:
        print(f"  {C}{label:<14}{R}: {value}")
    print(f"{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}\n")

    input(f"{DG}Press ENTER to return...{R}")
