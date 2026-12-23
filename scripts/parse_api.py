#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""将官方客户端控件 API Markdown 文档解析为结构化 JSON 数据。

用法:
    python scripts/parse_api.py path/to/api.md
    python scripts/parse_api.py path/to/api.md --output data/api.json
"""
from __future__ import annotations

import argparse
import json
import re
from collections import OrderedDict
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_OUTPUT = ROOT / "data" / "api.json"

# 官方文档中部分参数/返回值没有在签名或返回值列里写明类型，
# 这里按文档语义与旧版生成器约定补齐。
PARAM_TYPE_OVERRIDES = {
    "ClientUIBaseControl:SetControllerNavigation": {
        "navigationDir": "ControllerNavigationDir",
        "navigationMode": "ControllerNavigationMode",
        "navigationTarget": "ClientUIBaseControl?",
    },
    "ClientUIBaseControl:GetControllerNavigation": {
        "navigationDir": "ControllerNavigationDir",
    },
}

RETURN_NAME_TYPES = {
    "x": "number",
    "y": "number",
    "z": "number",
    "navigationMode": "ControllerNavigationMode",
    "navigationTarget": "ClientUIBaseControl",
}

SECTION_NUMBER_RE = re.compile(r"^\d+\.(.+)$")
CN_SECTION_RE = re.compile(r"^[一二三四五六七八九十]+、(.+)$")


def clean_inline(text: str) -> str:
    """清理 Markdown 行内标记，同时保留代码片段内容。"""
    s = text.strip()
    # 双反引号代码片段（例如按键 ` 的写法：`` ` ``）
    s = re.sub(r"``\s*(.+?)\s*``", lambda m: m.group(1), s)
    # 单反引号代码片段
    s = re.sub(r"`([^`]*)`", lambda m: m.group(1), s)
    # 粗体/斜体
    s = re.sub(r"\*\*(.+?)\*\*", lambda m: m.group(1), s)
    s = re.sub(r"__(.+?)__", lambda m: m.group(1), s)
    return s.strip()


def parse_frontmatter(lines: list[str]) -> tuple[dict[str, str], int]:
    meta: dict[str, str] = {}
    if not lines or lines[0].strip() != "---":
        return meta, 0
    for idx in range(1, len(lines)):
        line = lines[idx].strip()
        if line == "---":
            return meta, idx + 1
        if ":" in line:
            key, value = line.split(":", 1)
            meta[key.strip()] = value.strip().strip('"').strip("'")
    return meta, 0


def normalize_heading(title: str) -> str:
    title = title.strip()
    m = CN_SECTION_RE.match(title)
    if m:
        return m.group(1).strip()
    m = SECTION_NUMBER_RE.match(title)
    if m:
        return m.group(1).strip()
    return title


def extract_tables(lines: list[str]):
    """返回 (section_path, header, body_rows) 列表。"""
    tables = []
    headings: list[tuple[int, str]] = []
    i = 0
    while i < len(lines):
        line = lines[i]
        m = re.match(r"^(#{1,4})\s+(.*)", line)
        if m:
            level = len(m.group(1))
            title = normalize_heading(m.group(2))
            if level > 1:
                while headings and headings[-1][0] >= level:
                    headings.pop()
                headings.append((level, title))
        if line.strip().startswith("|"):
            rows = []
            while i < len(lines) and lines[i].strip().startswith("|"):
                cells = [
                    clean_inline(c)
                    for c in lines[i].strip().strip("|").split("|")
                ]
                rows.append(cells)
                i += 1
            if len(rows) >= 2:
                header = [clean_inline(c).strip("*").strip() for c in rows[0]]
                body = rows[2:]
                tables.append(([h[1] for h in headings], header, body))
            continue
        i += 1
    return tables


def split_top_level(text: str, sep: str = ",") -> list[str]:
    parts: list[str] = []
    depth = 0
    current = ""
    for ch in text:
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth -= 1
        if ch == sep and depth == 0:
            parts.append(current.strip())
            current = ""
        else:
            current += ch
    if current.strip():
        parts.append(current.strip())
    return parts


def parse_params(arg_text: str) -> list[dict]:
    params: list[dict] = []
    if not arg_text.strip():
        return params
    for part in split_top_level(arg_text):
        if part == "...":
            params.append({"name": "...", "type": "vararg", "optional": False})
            continue
        if part.startswith("...:"):
            params.append(
                {"name": "...", "type": part.split(":", 1)[1].strip(), "optional": False}
            )
            continue
        if ":" in part:
            name, typ = part.split(":", 1)
            name = name.strip()
            typ = typ.strip()
        else:
            name, typ = part.strip(), "any"
        optional = typ.endswith("?")
        if name.endswith("?"):
            name = name[:-1]
            optional = True
        params.append({"name": name, "type": typ, "optional": optional})
    return params


def parse_signature(signature: str) -> tuple[str, list[dict]]:
    if signature.strip() == "debug.traceback([message[, level]])":
        return "debug.traceback", [
            {"name": "message", "type": "any", "optional": True},
            {"name": "level", "type": "any", "optional": True},
        ]
    m = re.match(r"^([\w\.:]+)\((.*)\)$", signature.strip())
    if not m:
        raise ValueError(f"无法解析签名: {signature!r}")
    head, arg_text = m.groups()
    return head, parse_params(arg_text)


def parse_returns(cell: str) -> list[dict]:
    cell = cell.strip()
    if cell in ("", "—", "-", "无"):
        return []
    m = re.match(r"^(.+?):\s*(.+)$", cell)
    if m:
        names_text, typ = m.group(1), m.group(2).strip()
        names = [n.strip() for n in names_text.split(",") if n.strip()]
        return [{"name": name, "type": typ} for name in names]
    if "," in cell:
        names = [n.strip() for n in cell.split(",") if n.strip()]
        returns = []
        for name in names:
            if name not in RETURN_NAME_TYPES:
                raise ValueError(f"无法推断返回值类型: {cell!r} ({name})")
            returns.append({"name": name, "type": RETURN_NAME_TYPES[name]})
        return returns
    return [{"name": None, "type": cell}]


def class_from_section(section: list[str]) -> str | None:
    for title in reversed(section):
        if re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", title) and title not in (
            "game",
            "API",
        ):
            return title
    return None


def make_param_list(params: list[dict], overrides: dict[str, str]) -> list[dict]:
    result = []
    for p in params:
        item = dict(p)
        if item["name"] in overrides:
            item["type"] = overrides[item["name"]]
            item["optional"] = item["type"].endswith("?")
        result.append(item)
    return result


def parse_api(markdown_path: Path) -> dict:
    text = markdown_path.read_text(encoding="utf-8")
    lines = text.splitlines()
    frontmatter, _ = parse_frontmatter(lines)
    tables = extract_tables(lines)

    entries: list[dict] = []
    entry_index: dict[str, int] = {}
    enums: dict[str, list[dict]] = OrderedDict()
    inheritance: dict[str, str] = OrderedDict()
    skipped_tables: list[dict] = []
    warnings: list[str] = []

    def add_entry(entry: dict) -> None:
        eid = entry["id"]
        if eid in entry_index:
            # 同一 API 会在多个章节重复出现（如脚本逐帧控制与 Script 类方法），
            # 保留原位置并用较完整的类章节内容更新。
            entries[entry_index[eid]] = entry
        else:
            entry_index[eid] = len(entries)
            entries.append(entry)

    for section, header, body in tables:
        if not header:
            continue
        first = header[0]

        # 术语约定表：不生成 API 数据
        if first == "名词中文":
            continue

        # 1. 脚本生命周期
        if first == "函数" and len(header) >= 3 and header[1] == "参数":
            for row in body:
                if len(row) < 3:
                    continue
                signature, params_cell, doc = row[0], row[1], row[2]
                head, params = parse_signature(signature)
                if params_cell not in ("", "无", "—"):
                    type_overrides = {}
                    for m in re.finditer(r"(\w+)\s*:\s*([^,，]+)", params_cell):
                        type_overrides[m.group(1).strip()] = m.group(2).strip()
                    params = make_param_list(params, type_overrides)
                add_entry(
                    {
                        "id": head,
                        "kind": "function",
                        "owner": None,
                        "name": head,
                        "signature": signature,
                        "params": params,
                        "returns": [],
                        "doc": doc,
                        "class": "",
                        "section": section,
                    }
                )
            continue

        # 2. 函数 / 方法 / 构造函数表
        if first in ("函数", "方法", "构造函数") and len(header) >= 3 and header[1] == "返回值":
            cls = class_from_section(section)
            for row in body:
                if len(row) < 3:
                    continue
                signature, returns_cell, doc = row[0], row[1], row[2]
                head, params = parse_signature(signature)

                if ":" in head:
                    owner, name = head.split(":", 1)
                    klass = "Script" if owner == "script" else owner
                    kind = "method"
                    entry_id = f"{owner}:{name}"
                elif head == "Color":
                    owner, name, klass, kind, entry_id = None, "Color", "Color", "function", "Color"
                elif "." in head:
                    owner, name = head.split(".", 1)
                    klass = owner if owner in ("game", "Color") else ""
                    kind = "function"
                    entry_id = head
                elif first == "方法" and cls:
                    owner, name, klass, kind = cls, head, cls, "method"
                    entry_id = f"{cls}:{head}"
                else:
                    owner, name, klass, kind, entry_id = None, head, "", "function", head

                if entry_id in PARAM_TYPE_OVERRIDES:
                    params = make_param_list(params, PARAM_TYPE_OVERRIDES[entry_id])
                returns = parse_returns(returns_cell)

                add_entry(
                    {
                        "id": entry_id,
                        "kind": kind,
                        "owner": owner,
                        "name": name,
                        "signature": signature,
                        "params": params,
                        "returns": returns,
                        "doc": doc,
                        "class": klass,
                        "section": section,
                    }
                )
            continue

        # 3. 字段表
        if first == "字段" and len(header) >= 4 and header[1] == "类型":
            cls = class_from_section(section) or ""
            access_map = {"只读": "readonly", "读写": "readwrite"}
            for row in body:
                if len(row) < 4:
                    continue
                fields_text, typ, access, doc = row[0], row[1], row[2], row[3]
                access_value = access_map.get(access, access)
                for name in [x.strip() for x in re.split(r"[,，]", fields_text) if x.strip()]:
                    add_entry(
                        {
                            "id": f"{cls}.{name}",
                            "kind": "field",
                            "owner": cls,
                            "name": name,
                            "type": typ,
                            "access": access_value,
                            "doc": doc,
                            "class": cls,
                            "section": section,
                        }
                    )
            continue

        # 4. 全局变量表
        if first == "名称" and len(header) >= 3 and header[1] == "类型":
            for row in body:
                if len(row) < 3:
                    continue
                name, typ, doc = row[0], row[1], row[2]
                add_entry(
                    {
                        "id": name,
                        "kind": "global",
                        "owner": None,
                        "name": name,
                        "type": typ,
                        "doc": doc,
                        "class": "",
                        "section": section,
                    }
                )
            continue

        # 5. 枚举表
        if first == "枚举名":
            for row in body:
                if len(row) < 3:
                    continue
                enum_full_name, value, desc = row[0], row[1], row[2]
                extra = row[3] if len(row) > 3 else None
                enum_name = enum_full_name.split(".")[-1]
                enums.setdefault(enum_name, []).append(
                    {"name": value, "desc": desc, "extra": extra if extra not in ("", None) else None}
                )
            continue

        # 6. 控件继承关系表
        if first == "类型" and len(header) >= 2 and header[1] == "控件名":
            for row in body:
                if len(row) >= 2 and row[0]:
                    inheritance[row[0]] = "ClientUIBaseControl"
            continue

        skipped_tables.append(
            {"header": header, "section": section, "first_row_sample": body[0] if body else []}
        )
        warnings.append(
            f"跳过未识别表格: 表头={header}  章节={'/'.join(section)}"
        )

    # 统计
    functions = sum(1 for e in entries if e["kind"] in ("function", "method"))
    fields = sum(1 for e in entries if e["kind"] == "field")
    globals_count = sum(1 for e in entries if e["kind"] == "global")
    enum_values = sum(len(v) for v in enums.values())

    meta = {
        "source": frontmatter.get("title", "客户端控件API文档"),
        "source_id": frontmatter.get("id", ""),
        "source_url": frontmatter.get("source", ""),
        "source_updated": frontmatter.get("updated", ""),
        "generated_at": datetime.now().isoformat(timespec="seconds"),
        "counts": {
            "entries": len(entries),
            "functions": functions,
            "fields": fields,
            "globals": globals_count,
            "enum_types": len(enums),
            "enum_values": enum_values,
            "warnings": len(warnings),
        },
    }

    return {
        "meta": meta,
        "entries": entries,
        "enums": enums,
        "inheritance": inheritance,
        "skipped_tables": skipped_tables,
        "warnings": warnings,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", nargs="?", default="api.md", help="api.md 文件路径")
    parser.add_argument(
        "--output",
        default=str(DEFAULT_OUTPUT),
        help="输出 JSON 路径（默认: data/api.json）",
    )
    args = parser.parse_args()

    source = Path(args.source)
    if not source.exists():
        raise SystemExit(f"未找到输入文件: {source}")

    data = parse_api(source)
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open("w", encoding="utf-8", newline="\n") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
        f.write("\n")

    counts = data["meta"]["counts"]
    print(
        f"已生成 {output}: {counts['entries']} 条条目（{counts['functions']} 个函数/方法，"
        f"{counts['fields']} 个字段，{counts['globals']} 个全局变量），"
        f"{counts['enum_types']} 种枚举 / {counts['enum_values']} 个枚举值"
    )


if __name__ == "__main__":
    main()
