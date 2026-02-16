#!/usr/bin/env python3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def is_ignored(path: Path) -> bool:
    ignored_parts = {"node_modules", ".venv", ".git", "__pycache__"}
    return any(part in ignored_parts for part in path.parts)


def in_scope(path: Path) -> bool:
    if path == Path("README.md") or path == Path("README.zh.md"):
        return True
    if path.parts and path.parts[0] in {"docs", "plugins"}:
        return True
    return False


def all_markdown_files() -> list[Path]:
    files: list[Path] = []
    for file in ROOT.rglob("*.md"):
        rel = file.relative_to(ROOT)
        if is_ignored(rel):
            continue
        if not in_scope(rel):
            continue
        files.append(rel)
    return files


def english_base_path(path: Path) -> Path:
    if path.name.endswith(".zh.md"):
        stem = path.name[:-6]
        return path.with_name(stem + ".md")
    return path


def chinese_pair_path(path: Path) -> Path:
    return path.with_name(path.stem + ".zh.md")


def main() -> int:
    files = all_markdown_files()
    english_files = sorted([p for p in files if not p.name.endswith(".zh.md")])
    chinese_files = sorted([p for p in files if p.name.endswith(".zh.md")])

    missing_chinese: list[Path] = []
    for eng in english_files:
        zh = chinese_pair_path(eng)
        if zh not in chinese_files:
            missing_chinese.append(eng)

    orphan_chinese: list[Path] = []
    english_set = set(english_files)
    for zh in chinese_files:
        eng = english_base_path(zh)
        if eng not in english_set:
            orphan_chinese.append(zh)

    if missing_chinese:
        print("Missing Chinese pair for English docs:")
        for item in missing_chinese:
            print(f"- {item}")
    else:
        print("No missing Chinese pairs.")

    if orphan_chinese:
        print("Orphan Chinese docs without English source:")
        for item in orphan_chinese:
            print(f"- {item}")
    else:
        print("No orphan Chinese docs.")

    return 1 if missing_chinese or orphan_chinese else 0


if __name__ == "__main__":
    raise SystemExit(main())
