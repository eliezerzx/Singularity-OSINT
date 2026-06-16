#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - Main Menu
# Author: Eliezer Carvalho
# License: GNU General Public License v1.0

import os
import sys

# ── Cores ANSI ───────────────────────────────────────────────
R   = "\033[0m"
G   = "\033[92m"
C   = "\033[96m"
W   = "\033[97m"
M   = "\033[95m"
Y   = "\033[93m"
RE  = "\033[91m"
DG  = "\033[90m"
BLU = "\033[94m"
DM  = "\033[35m"

PROMPT = f"\n{G}[{M}#{G}SINGULARITYOSINT{M}#{G}]{M}-->{R} "

# ── Menu ─────────────────────────────────────────────────────
def _menu_text():
    return f"""
{DG}  ╔{'═'*54}╗{R}
{DG}  ║{R}{W}{'SINGULARITYOSINT — SELECT MODULE':^54}{R}{DG}║{R}
{DG}  ╠{'═'*54}╣{R}
{DG}  ║{R}                                                      {DG}║{R}
{DG}  ║{R}   {C}[ 01 ]{R} {W}Username Search       {C}[ 08 ]{R} {W}Email Search       {DG}║{R}
{DG}  ║{R}   {C}[ 02 ]{R} {W}Phone Lookup          {C}[ 09 ]{R} {W}Social Media Scan  {DG}║{R}
{DG}  ║{R}   {C}[ 03 ]{R} {W}IP / GeoLocation      {C}[ 10 ]{R} {W}Domain / DNS       {DG}║{R}
{DG}  ║{R}   {C}[ 04 ]{R} {W}WhoIS Lookup          {C}[ 11 ]{R} {W}Generate Dork      {DG}║{R}
{DG}  ║{R}   {C}[ 05 ]{R} {W}Name Search           {C}[ 12 ]{R} {W}Generate QR Code   {DG}║{R}
{DG}  ║{R}   {C}[ 06 ]{R} {W}Proxy Scraper         {C}[ 13 ]{R} {W}Generate Report    {DG}║{R}
{DG}  ║{R}   {C}[ 07 ]{R} {W}URL Analyzer          {C}[ 14 ]{R} {W}Settings           {DG}║{R}
{DG}  ║{R}                                                      {DG}║{R}
{DG}  ║{R}   {RE}[ 00 ]{R} {W}Exit                                           {DG}║{R}
{DG}  ║{R}                                                      {DG}║{R}
{DG}  ╚{'═'*54}╝{R}"""


# ── Dispatcher ───────────────────────────────────────────────
def _dispatch(opt):
    opt = opt.strip().zfill(2)

    if opt == "01":
        from Core.Modules import Username
        Username.run()

    elif opt == "02":
        from Core.Modules import Phone
        Phone.run()

    elif opt == "03":
        from Core.Modules import IP
        IP.run()

    elif opt == "04":
        from Core.Modules import WhoIs
        WhoIs.run()

    elif opt == "05":
        from Core.Modules import NameSearch
        NameSearch.run()

    elif opt == "06":
        from Core.Modules import ProxyScraper
        ProxyScraper.run()

    elif opt == "07":
        from Core.Modules import URLAnalyzer
        URLAnalyzer.run()

    elif opt == "08":
        from Core.Modules import EmailSearch
        EmailSearch.run()

    elif opt == "09":
        from Core.Modules import SocialMedia
        SocialMedia.run()

    elif opt == "10":
        from Core.Modules import DNS
        DNS.run()

    elif opt == "11":
        from Core.Modules import Dork
        Dork.run()

    elif opt == "12":
        from Core.Modules import QRCode
        QRCode.run()

    elif opt == "13":
        from Core.Modules import Report
        Report.run()

    elif opt == "14":
        from Core.Modules import Settings
        Settings.run()

    elif opt == "00":
        print(f"\n{G}[+]{W} Goodbye.{R}\n")
        sys.exit(0)

    else:
        print(f"\n{Y}[!]{W} Invalid option.{R}")
        _pause()


def _pause():
    input(f"\n{DG}  Press ENTER to continue...{R}")


# ── Loop principal ────────────────────────────────────────────
def show(banner_fn):
    while True:
        banner_fn()
        print(_menu_text())
        try:
            opt = input(PROMPT).strip()
        except (KeyboardInterrupt, EOFError):
            print(f"\n{Y}[!]{W} Interrupted.{R}\n")
            sys.exit(0)

        if not opt:
            continue

        _dispatch(opt)
