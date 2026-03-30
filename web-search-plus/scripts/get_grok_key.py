#!/usr/bin/env python3
"""Get Grok API key from OpenClaw config"""
import json
import os

config_path = os.path.expanduser("~/.openclaw/openclaw.json")
try:
    with open(config_path) as f:
        config = json.load(f)
    
    providers = config.get("models", {}).get("providers", {})
    metapi = providers.get("metapi", {})
    api_key = metapi.get("apiKey", "")
    
    if api_key:
        print(api_key)
except Exception:
    pass
