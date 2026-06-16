#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - Main Menu
# Author: Eliezer Carvalho

import os
import sys

# Cores ANSI
R  = "\033[0m"
G  = "\033[92m"
C  = "\033[96m"
W  = "\033[97m"
M  = "\033[95m"
Y  = "\033[93m"
DG = "\033[90m"

PROMPT = f"{G}[{M}#{G}SINGULARITYOSINT{G}#{M}]{G}-->{R} "

MENU = f"""
{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}
  {C}[01]{R} Username Search       {C}[08]{R} Email Search
  {C}[02]{R} Phone Lookup          {C}[09]{R} Social Media
  {C}[03]{R} IP / GeoLocation      {C}[10]{R} Domain / DNS
  {C}[04]{R} WhoIS Lookup          {C}[11]{R} Image to ASCII
  {C}[05]{R} Generate QR Code      {C}[12]{R} Generate Report (PDF)
  {C}[06]{R} Proxy Manager         {C}[13]{R} Settings
  {C}[07]{R} URL Analyzer          {C}[00]{R} Exit
{DG}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━{R}
"""

def show(banner_fn):
    while True:
        banner_fn()
        print(MENU)
        try:
            opt = input(PROMPT).strip()
        except (KeyboardInterrupt, EOFError):
            print(f"\n{Y}[!] Interrupted. Exiting...{R}\n")
            sys.exit(0)

        if opt == "00" or opt.lower() in ("exit", "quit", "q"):
            print(f"\n{G}[+] Goodbye.{R}\n")
            sys.exit(0)

        elif opt == "01":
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
            from Core.Modules import QRCode
            QRCode.run()

        elif opt == "11":
            from Core.Modules import AsciiConverter
            AsciiConverter.run()

        else:
            print(f"\n{Y}[!] Module not yet implemented. Stay tuned.{R}\n")
            input(f"{DG}Press ENTER to continue...{R}")
