#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - Username Search Module
# Author: Eliezer Carvalho
# License: GNU General Public License v1.0

import requests
import threading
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

SITES = [
    {"name": "GitHub",         "url": "https://github.com/{}",                      "code": 200,  "error": "Not Found"},
    {"name": "Twitter/X",      "url": "https://twitter.com/{}",                     "code": 200,  "error": "this account doesn't exist"},
    {"name": "Instagram",      "url": "https://www.instagram.com/{}/",              "code": 200,  "error": "Page Not Found"},
    {"name": "Reddit",         "url": "https://www.reddit.com/user/{}/",            "code": 200,  "error": "Sorry, nobody"},
    {"name": "TikTok",         "url": "https://www.tiktok.com/@{}",                 "code": 200,  "error": "Couldn't find"},
    {"name": "YouTube",        "url": "https://www.youtube.com/@{}",                "code": 200,  "error": "not available"},
    {"name": "LinkedIn",       "url": "https://www.linkedin.com/in/{}/",            "code": 200,  "error": "Page not found"},
    {"name": "Pinterest",      "url": "https://www.pinterest.com/{}/",              "code": 200,  "error": "Hmm"},
    {"name": "Twitch",         "url": "https://www.twitch.tv/{}",                   "code": 200,  "error": "Sorry"},
    {"name": "Steam",          "url": "https://steamcommunity.com/id/{}",           "code": 200,  "error": "The specified profile"},
    {"name": "Telegram",       "url": "https://t.me/{}",                            "code": 200,  "error": "If you have Telegram"},
    {"name": "Spotify",        "url": "https://open.spotify.com/user/{}",           "code": 200,  "error": "Page not found"},
    {"name": "SoundCloud",     "url": "https://soundcloud.com/{}",                  "code": 200,  "error": "We can't find"},
    {"name": "Patreon",        "url": "https://www.patreon.com/{}",                 "code": 200,  "error": "The page you"},
    {"name": "Flickr",         "url": "https://www.flickr.com/people/{}",           "code": 200,  "error": "Page Not Found"},
    {"name": "Vimeo",          "url": "https://vimeo.com/{}",                       "code": 200,  "error": "Page not found"},
    {"name": "Keybase",        "url": "https://keybase.io/{}",                      "code": 200,  "error": "Page not found"},
    {"name": "HackerNews",     "url": "https://news.ycombinator.com/user?id={}",    "code": 200,  "error": "No such user"},
    {"name": "GitLab",         "url": "https://gitlab.com/{}",                      "code": 200,  "error": "404"},
    {"name": "DeviantArt",     "url": "https://www.deviantart.com/{}",              "code": 200,  "error": "Not Found"},
    {"name": "Replit",         "url": "https://replit.com/@{}",                     "code": 200,  "error": "404"},
    {"name": "Roblox",         "url": "https://www.roblox.com/user.aspx?username={}","code": 200, "error": "404"},
    {"name": "HackerOne",      "url": "https://hackerone.com/{}",                   "code": 200,  "error": "Page not found"},
    {"name": "Medium",         "url": "https://medium.com/@{}",                     "code": 200,  "error": "Page not found"},
    {"name": "Tumblr",         "url": "https://{}.tumblr.com",                      "code": 200,  "error": "There's nothing here"},
]

HEADERS = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120.0"}

_lock  = threading.Lock()
_found = []
_done  = 0


def _check(site, username, proxies):
    global _done
    url = site["url"].format(username)
    try:
        r = requests.get(url, headers=HEADERS, proxies=proxies, timeout=10, allow_redirects=True)
        ok = (r.status_code == site["code"]) and (site["error"].lower() not in r.text.lower())
        with _lock:
            _done += 1
            if ok:
                print(f"  {G}[+]{R} {site['name']:<16} {C}{url}{R}")
                _found.append({"site": site["name"], "url": url})
            else:
                print(f"  {RE}[-]{R} {site['name']:<16} {DG}Not found{R}")
    except requests.exceptions.RequestException:
        with _lock:
            _done += 1
            print(f"  {Y}[!]{R} {site['name']:<16} {DG}Timeout / Error{R}")


def _save_log(username, results):
    try:
        os.makedirs("Logs", exist_ok=True)
        ts   = datetime.now().strftime("%Y%m%d_%H%M%S")
        path = f"Logs/username_{username}_{ts}.txt"
        with open(path, "w", encoding="utf-8") as f:
            f.write(f"SingularityOSINT — Username Search\n")
            f.write(f"Target   : {username}\n")
            f.write(f"Date     : {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write(f"Found    : {len(results)}/{len(SITES)}\n")
            f.write("=" * 50 + "\n\n")
            for r in results:
                f.write(f"[+] {r['site']:<16} {r['url']}\n")
        print(f"\n  {G}[+]{R} Log saved: {C}{path}{R}")
    except Exception as e:
        print(f"\n  {Y}[!]{R} Could not save log: {e}")


def run():
    global _found, _done
    _found = []
    _done  = 0

    print(f"\n{DG}  ╔{'═'*52}╗{R}")
    print(f"{DG}  ║{R}{C}{'  USERNAME SEARCH':^52}{R}{DG}║{R}")
    print(f"{DG}  ╚{'═'*52}╝{R}")
    print(f"\n  {DG}Search a username across {len(SITES)} platforms.{R}")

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
        username = input(PROMPT).strip()
    except (KeyboardInterrupt, EOFError):
        return

    if not username:
        print(f"\n  {Y}[!]{W} Username cannot be empty.{R}")
        input(f"\n{DG}  Press ENTER to return...{R}")
        return

    print(f"\n  {W}Target  :{R} {G}{username}{R}")
    print(f"  {W}Sites   :{R} {len(SITES)}")
    print(f"  {W}Threads :{R} {len(SITES)}")
    print(f"\n{DG}  {'─'*52}{R}\n")

    threads = []
    for site in SITES:
        t = threading.Thread(target=_check, args=(site, username, proxies))
        t.daemon = True
        threads.append(t)
        t.start()

    for t in threads:
        t.join()

    print(f"\n{DG}  {'─'*52}{R}")
    print(f"  {G}[+]{R} Found {G}{len(_found)}{R}/{len(SITES)} profiles for {C}{username}{R}")

    if _found and Config.get("Settings", "Log_Session", fallback="True") == "True":
        _save_log(username, _found)

    input(f"\n{DG}  Press ENTER to return...{R}")
