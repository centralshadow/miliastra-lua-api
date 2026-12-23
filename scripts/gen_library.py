#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""从 data/api.json 生成 LuaCATS/EmmyLua 注解定义文件 library/ugc_api.lua。

用法:
    python scripts/gen_library.py
    python scripts/gen_library.py --data data/api.json --output library/ugc_api.lua
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_DATA = ROOT / "data" / "api.json"
DEFAULT_OUTPUT = ROOT / "library" / "ugc_api.lua"
DOC_URL = "https://act.mihoyo.com/ys/ugc/tutorial/detail/mhtakr07vej4"


def collect_classes(entries: list[dict], inheritance: dict[str, str]) -> list[str]:
    classes: set[str] = set(inheritance.keys())
    classes.update(inheritance.values())
    for entry in entries:
        if entry.get("class"):
            klass = entry["class"]
            if entry["kind"] in ("field", "method") or klass == "Color":
                classes.add(klass)
    return sorted(classes)


def format_param_type(param: dict) -> str:
    typ = param.get("type", "any")
    if param.get("optional") and not typ.endswith("?"):
        typ += "?"
    return typ


def emit_function(entry: dict, indent: str = "") -> list[str]:
    lines: list[str] = []
    doc = entry.get("doc", "")
    if doc:
        lines.append(f"{indent}---{doc}")

    for param in entry.get("params", []):
        name = param["name"]
        typ = format_param_type(param)
        if name == "...":
            if typ == "vararg":
                typ = "any"
            lines.append(f"{indent}---@vararg {typ}")
        else:
            lines.append(f"{indent}---@param {name} {typ}")

    for ret in entry.get("returns", []):
        typ = ret.get("type", "any")
        if ret.get("name"):
            lines.append(f"{indent}---@return {typ} {ret['name']}")
        else:
            lines.append(f"{indent}---@return {typ}")

    if entry["kind"] == "method":
        owner = entry.get("owner") or ""
        receiver = "Script" if owner == "script" else owner
        fqn = f"{receiver}:{entry['name']}"
    else:
        if entry.get("owner"):
            fqn = f"{entry['owner']}.{entry['name']}"
        else:
            fqn = entry["name"]

    args = ", ".join(p["name"] for p in entry.get("params", []))
    lines.append(f"{indent}function {fqn}({args}) end")
    return lines


def emit_class(
    klass: str,
    entries: list[dict],
    inheritance: dict[str, str],
) -> list[str]:
    lines: list[str] = []
    if klass in inheritance:
        lines.append(f"---@class {klass} : {inheritance[klass]}")
    else:
        lines.append(f"---@class {klass}")

    fields = [e for e in entries if e["kind"] == "field" and e["class"] == klass]
    for field in fields:
        doc = field.get("doc", "")
        suffix = f" {doc}" if doc else ""
        lines.append(f"---@field {field['name']} {field['type']}{suffix}")

    if klass == "Color":
        ctor = next((e for e in entries if e["id"] == "Color"), None)
        if ctor:
            params = ", ".join(
                f"{p['name']}: {format_param_type(p)}" for p in ctor.get("params", [])
            )
            ret_type = "ColorValue"
            if ctor.get("returns"):
                ret_type = ctor["returns"][0].get("type", ret_type)
            lines.append(f"---@operator call fun({params}): {ret_type}")

    lines.append(f"{klass} = {{}}")

    if klass == "Color":
        # Color 构造函数已通过 @operator 声明，这里输出静态函数 Color.FromRGB 等
        color_funcs = [
            e
            for e in entries
            if e["kind"] == "function"
            and e.get("owner") == "Color"
            and e["id"] != "Color"
        ]
        for func in color_funcs:
            lines.append("")
            lines.extend(emit_function(func))
        return lines

    methods = [
        e
        for e in entries
        if e["kind"] == "method" and e.get("class") == klass
    ]
    for method in methods:
        lines.append("")
        lines.extend(emit_function(method))
    return lines


def generate_library(data: dict) -> str:
    entries: list[dict] = data["entries"]
    enums: dict[str, list[dict]] = data.get("enums", {})
    inheritance: dict[str, str] = data.get("inheritance", {})
    classes = collect_classes(entries, inheritance)

    lines: list[str] = [
        "---@meta",
        "-- ===========================================================================",
        "-- 原神·千星奇域 客户端脚本 API 定义",
        "-- 由 scripts/gen_library.py 根据 data/api.json 自动生成，请勿手工编辑",
        f"-- 文档: {DOC_URL}",
        "-- ===========================================================================",
        "",
        "-- ============ 全局变量 ============",
        "---@type Script",
        "script = {}",
        "",
        "-- ============ 全局函数 ============",
    ]

    standalone = [
        e
        for e in entries
        if e["kind"] == "function" and e.get("owner") is None and e.get("class") != "Color"
    ]
    for idx, entry in enumerate(standalone):
        if idx:
            lines.append("")
        lines.extend(emit_function(entry))

    for owner, title in (("game", "game"), ("math", "math"), ("debug", "debug")):
        owned = [
            e
            for e in entries
            if e["kind"] == "function" and e.get("owner") == owner
        ]
        if not owned:
            continue
        lines.extend(["", f"-- ============ 全局表 {title} ============"])
        if owner == "game":
            lines.append("game = {}")
        for idx, entry in enumerate(owned):
            if idx or owner == "game":
                lines.append("")
            lines.extend(emit_function(entry))

    lines.extend(["", "-- ============ 类定义 ============"])
    for idx, klass in enumerate(classes):
        if idx:
            lines.append("")
        lines.extend(emit_class(klass, entries, inheritance))

    if enums:
        lines.extend(["", "-- ============ 枚举 ============", "Enum = {}"])
        for enum_name in sorted(enums):
            values = enums[enum_name]
            lines.extend(
                [
                    "",
                    f"---@enum {enum_name}",
                    f"Enum.{enum_name} = {{",
                ]
            )
            for value in values:
                comment = f" -- {value['desc']}" if value.get("desc") else ""
                lines.append(f'    {value["name"]} = "{value["name"]}",{comment}')
            lines.append("}")

    lines.extend(
        [
            "",
            "-- ============ 类型别名 ============",
            "---颜色值，由 Color(...) 创建",
            "---@alias ColorValue table",
        ]
    )

    return "\n".join(lines) + "\n"


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--data", default=str(DEFAULT_DATA), help="api.json 路径（默认: data/api.json）"
    )
    parser.add_argument(
        "--output",
        default=str(DEFAULT_OUTPUT),
        help="输出 Lua 文件路径（默认: library/ugc_api.lua）",
    )
    args = parser.parse_args()

    data_path = Path(args.data)
    if not data_path.exists():
        raise SystemExit(f"未找到数据文件: {data_path}")
    data = json.loads(data_path.read_text(encoding="utf-8"))
    content = generate_library(data)

    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open("w", encoding="utf-8", newline="\n") as f:
        f.write(content)

    print(
        f"已生成 {output}: {len(content.splitlines())} 行，"
        f"{len(data['entries'])} 条条目，{len(data.get('enums', {}))} 种枚举"
    )


if __name__ == "__main__":
    main()
