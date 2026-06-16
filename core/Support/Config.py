#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# SingularityOSINT - Config Reader
# Author: Eliezer Carvalho

import configparser
import os

CONFIG_PATH = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "../../SingularityOSINT/Configuration/Configuration.ini"
)

def load():
    config = configparser.ConfigParser()
    config.read(CONFIG_PATH)
    return config

def get(section, key, fallback=None):
    config = load()
    return config.get(section, key, fallback=fallback)
