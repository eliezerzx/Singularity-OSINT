#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - Username Search Module
# Author: Eliezer Carvalho

import requests
from Core.Support import Config

R  = "\033[0m"
G  = "\033[92m"
C  = "\033[96m"
W  = "\033[97m"
Y  = "\033[93m"
RE = "\033[91m"
DG = "\033[90m"

PROMPT = f"{G}[{C}USERNAME{G}]-->{R} "

# Lista de sites para verificar (expansível)
SITES = [
    {"name": "GitHub",      "url": "https://github.com/{}",            "error": "Not Found"},
    {"name": "Twitter/X",   "url": "https://twitter.com/{}",           "error": "Sorry"},
    {"name": "Instagram",   "url": "https://www.instagram.com/{}/",    "error": "Sorry, this page"},
    {"name": "Reddit",      "url": "https://www.reddit.com/user/{}/",  "error": "Sorry, nobody"},
    {"name": "TikTok",      "url": "https://www.tiktok.com/@{}",       "error": "Couldn't find"},
    {"name": "LinkedIn",    "url": "https://www.linkedin.com/in/{}/",  "error": "Page not found"},
    {"name": "YouTube",     "url": "https://www.youtube.com/@{}",      "error": "not available"},
    {"name": "Pinterest",   "url": "https://www.pinterest.com/{}/",    "error": "Hmm"},
    {"name": "Twitch",      "url": "https://www.twitch.tv/{}",         "error": "Sorry"},
    {"name": "Steam",       "url": "https://steamcommunity.com/id/{}", "error": "The specified profile"},
]

HEADERS = {
    "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"
}

def run():
    print(f"\n{C}[ USERNAME SEARCH ]{R}")
    print(f"{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}")

    # Proxy config
    proxy_path = Config.get("Settings", "Proxy_List", fallback=None)
    proxies = None
    if proxy_path:
        try:
            with open(proxy_path) as f:
                lines = [l.strip() for l in f if l.strip() and not l.startswith("#")]
            if lines:
                p = lines[0]
                proxies = {"http": f"http://{p}", "https": f"http://{p}"}
        except FileNotFoundError:
            pass

    try:
        username = input(PROMPT).strip()
    except (KeyboardInterrupt, EOFError):
        return

    if not username:
        print(f"{Y}[!] Username cannot be empty.{R}\n")
        return

    print(f"\n{W}Searching for: {G}{username}{R}\n")
    found = []

    for site in SITES:
        url = site["url"].format(username)
        try:
            r = requests.get(url, headers=HEADERS, proxies=proxies, timeout=8)
            if r.status_code == 200 and site["error"].lower() not in r.text.lower():
                print(f"  {G}[+]{R} {site['name']:<15} {C}{url}{R}")
                found.append({"site": site["name"], "url": url})
            else:
                print(f"  {RE}[-]{R} {site['name']:<15} {DG}Not found{R}")
        except requests.exceptions.RequestException:
            print(f"  {Y}[!]{R} {site['name']:<15} {DG}Timeout / Error{R}")

    print(f"\n{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}")
    print(f"{G}[+] Found {len(found)}/{len(SITES)} profiles.{R}\n")
    input(f"{DG}Press ENTER to return...{R}")
