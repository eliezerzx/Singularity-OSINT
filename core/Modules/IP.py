#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - IP / GeoLocation Module
# Author: Eliezer Carvalho
# License: GNU General Public License v1.0

import requests
import socket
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

HEADERS = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}


def _my_ip():
    try:
        r = requests.get("https://api.ipify.org?format=json", timeout=5)
        return r.json().get("ip", "Unknown")
    except Exception:
        return "Unknown"


def _lookup(ip, proxies=None):
    try:
        r = requests.get(
            f"http://ip-api.com/json/{ip}?fields=66846719",
            headers=HEADERS,
            proxies=proxies,
            timeout=10
        )
        return r.json()
    except Exception as e:
        return {"status": "fail", "message": str(e)}


def _resolve(target):
    """Retorna (ip, hostname)"""
    try:
        ip   = socket.gethostbyname(target)
        host = socket.getfqdn(target)
        return ip, host
    except socket.gaierror:
        # Talvez já seja um IP
        try:
            host = socket.getfqdn(target)
            return target, host
        except Exception:
            return target, "N/A"


def _save_log(ip, data):
    try:
        os.makedirs("Logs", exist_ok=True)
        ts   = datetime.now().strftime("%Y%m%d_%H%M%S")
        safe = ip.replace(".", "_")
        path = f"Logs/ip_{safe}_{ts}.txt"
        with open(path, "w", encoding="utf-8") as f:
            f.write("SingularityOSINT — IP / GeoLocation\n")
            f.write(f"Date: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write("=" * 40 + "\n\n")
            for k, v in data.items():
                f.write(f"{k:<16}: {v}\n")
        print(f"\n  {G}[+]{R} Log saved: {C}{path}{R}")
    except Exception as e:
        print(f"\n  {Y}[!]{R} Could not save log: {e}")


def run():
    print(f"\n{DG}  ╔{'═'*52}╗{R}")
    print(f"{DG}  ║{R}{C}{'  IP / GEOLOCATION':^52}{R}{DG}║{R}")
    print(f"{DG}  ╚{'═'*52}╝{R}")

    my_ip = _my_ip()
    print(f"\n  {DG}Your current IP: {Y}{my_ip}{R}")
    print(f"  {DG}Enter an IP address or hostname (leave empty to use yours){R}")

    # Proxy
    proxy_path = Config.get("Settings", "Proxy_List", fallback=None)
    proxies = None
    if proxy_path:
        try:
            with open(proxy_path) as f:
                lines = [l.strip() for l in f if l.strip() and not l.startswith("#")]
            if lines:
                p = lines[0]
                proxies = {"http": f"http://{p}", "https": f"http://{p}"}
                print(f"  {G}[~]{R} Using proxy: {DG}{p}{R}")
        except FileNotFoundError:
            pass

    try:
        target = input(PROMPT).strip()
    except (KeyboardInterrupt, EOFError):
        return

    if not target:
        target = my_ip

    print(f"\n  {W}Resolving:{R} {G}{target}{R}")
    ip, hostname = _resolve(target)
    print(f"  {W}IP       :{R} {C}{ip}{R}")
    if hostname and hostname != ip:
        print(f"  {W}Hostname :{R} {C}{hostname}{R}")

    print(f"\n  {DG}Querying ip-api.com...{R}\n")
    d = _lookup(ip, proxies)

    if d.get("status") == "fail":
        print(f"  {RE}[!]{W} {d.get('message', 'Unknown error')}{R}")
        input(f"\n{DG}  Press ENTER to return...{R}")
        return

    # Flags visuais
    proxy_flag   = f"{RE}Yes{R}" if d.get("proxy")   else f"{G}No{R}"
    mobile_flag  = f"{Y}Yes{R}"  if d.get("mobile")  else f"{G}No{R}"
    hosting_flag = f"{Y}Yes{R}"  if d.get("hosting") else f"{G}No{R}"

    rows = [
        ("IP",           d.get("query",      "N/A")),
        ("Hostname",     hostname or          "N/A"),
        ("Country",      f"{d.get('country','?')} ({d.get('countryCode','?')})"),
        ("Region",       d.get("regionName", "N/A")),
        ("City",         d.get("city",       "N/A")),
        ("ZIP",          d.get("zip",        "N/A")),
        ("Latitude",     str(d.get("lat",    "N/A"))),
        ("Longitude",    str(d.get("lon",    "N/A"))),
        ("Timezone",     d.get("timezone",   "N/A")),
        ("ISP",          d.get("isp",        "N/A")),
        ("Organization", d.get("org",        "N/A")),
        ("AS",           d.get("as",         "N/A")),
        ("Mobile",       mobile_flag),
        ("Proxy / VPN",  proxy_flag),
        ("Hosting",      hosting_flag),
    ]

    print(f"{DG}  {'─'*52}{R}\n")
    for label, value in rows:
        print(f"  {C}{label:<16}{R}: {W}{value}{R}")
    print(f"\n{DG}  {'─'*52}{R}")

    # Google Maps link
    lat = d.get("lat")
    lon = d.get("lon")
    if lat and lon:
        maps = f"https://www.google.com/maps?q={lat},{lon}"
        print(f"\n  {G}[~]{R} Maps: {C}{maps}{R}")

    # Log
    log_data = {k: str(v) for k, v in zip([r[0] for r in rows], [d.get("query"), hostname,
        f"{d.get('country')} ({d.get('countryCode')})", d.get("regionName"), d.get("city"),
        d.get("zip"), d.get("lat"), d.get("lon"), d.get("timezone"), d.get("isp"),
        d.get("org"), d.get("as"),
        "Yes" if d.get("mobile") else "No",
        "Yes" if d.get("proxy") else "No",
        "Yes" if d.get("hosting") else "No"])}

    if Config.get("Settings", "Log_Session", fallback="True") == "True":
        _save_log(ip, log_data)

    input(f"\n{DG}  Press ENTER to return...{R}")
