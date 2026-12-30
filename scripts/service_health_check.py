#!/usr/bin/env python3
#please check all python dependencies befor run the script
"""Lightweight HTTP/HTTPS health checker with JSON output."""

import json
import os
import sys
import urllib.error
import urllib.request
from datetime import datetime, timezone


def check_url(url: str, timeout: int) -> dict:
    req = urllib.request.Request(url, method="GET")
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            return {
                "url": url,
                "status_code": resp.status,
                "healthy": 200 <= resp.status < 400,
                "error": None,
            }
    except urllib.error.HTTPError as exc:
        return {
            "url": url,
            "status_code": exc.code,
            "healthy": False,
            "error": str(exc),
        }
    except Exception as exc:
        return {
            "url": url,
            "status_code": None,
            "healthy": False,
            "error": str(exc),
        }


def main() -> int:
    raw = os.getenv("HEALTH_ENDPOINTS", "http://localhost:8080/health")
    timeout = int(os.getenv("HEALTH_TIMEOUT_SECONDS", "5"))
    endpoints = [u.strip() for u in raw.split(",") if u.strip()]

    results = [check_url(url, timeout) for url in endpoints]
    all_healthy = all(item["healthy"] for item in results)

    payload = {
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "all_healthy": all_healthy,
        "checks": results,
    }
    print(json.dumps(payload, indent=2))
    return 0 if all_healthy else 1


if __name__ == "__main__":
    sys.exit(main())
