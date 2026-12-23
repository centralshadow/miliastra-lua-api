#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""兼容入口：实际生成逻辑位于 scripts/gen_readme.py。"""
from pathlib import Path
import runpy

if __name__ == "__main__":
    runpy.run_path(
        str(Path(__file__).resolve().parent / "scripts" / "gen_readme.py"),
        run_name="__main__",
    )
