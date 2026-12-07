#!/usr/bin/env python3
"""
MIZAN FULL REFACTOR RUNNER
=========================
A project-aware, backup-first refactoring runner for the supplied Mizan codebase.

What it DOES automatically:
- protects main/master and requires a clean Git working tree by default
- creates a complete ZIP backup before any edits
- corrects the confirmed misspelled paths found in the supplied project
- groups flat domain model files with their generated companions in per-model folders
- updates Dart import/part/export references after moves
- audits UI hardcoded strings, colors, dimensions, view logic and inline widget builders
- runs dart format, build_runner, flutter analyze and flutter test
- writes a JSON + Markdown report

Important limitation:
Moving arbitrary business logic from a View into the correct Cubit, or extracting
stateful widgets, requires understanding the data flow, lifecycle, controllers,
navigation and dependencies. A regex-only script cannot safely infer that.
This runner therefore DOES NOT silently rewrite those areas. It records exact
candidates in the report so they can be refactored without breaking behavior.

Usage (PowerShell):
  py mizan_full_refactor.py --project "D:\\mizan_app\\mizan" --dry-run
  py mizan_full_refactor.py --project "D:\\mizan_app\\mizan" --apply
  py mizan_full_refactor.py --project "D:\\mizan_app\\mizan" --apply --allow-dirty
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import os
import re
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path
from typing import Iterable

SKIP_DIRS = {
    ".git", ".dart_tool", "build", ".idea", ".vscode",
    ".mizan_patch_backup", ".mizan_refactor_backup",
}
GENERATED_SUFFIXES = (".freezed.dart", ".g.dart", ".config.dart")
TEXT_SUFFIXES = {".dart", ".yaml", ".yml", ".md", ".json"}

# Only confirmed misspellings observed in the uploaded project.
PATH_RENAMES = {
    "lib/app/funcation.dart": "lib/app/function.dart",
    "lib/data/mapper/auth_session_mappr.dart": "lib/data/mapper/auth_session_mapper.dart",
    "lib/data/mapper/get_list_trasaction_mapper.dart": "lib/data/mapper/get_list_transaction_mapper.dart",
    "lib/presentation/common/state_randrer": "lib/presentation/common/state_renderer",
    "lib/domain/repository/get_list_ transaction_repository.dart":
        "lib/domain/repository/get_list_transaction_repository.dart",
    "lib/domain/model/transaction_by_id_mode": "lib/domain/model/transaction_by_id_model",
}

UI_LITERAL_PATTERNS = {
    "hardcoded_ui_strings": re.compile(
        r"""(?:Text|RichText|TextSpan|InputDecoration|SnackBar|Tooltip|AlertDialog|BottomSheet)\s*\([\s\S]{0,240}?(?:'[^'\\\n]{2,}'|"[^"\\\n]{2,}")""",
        re.MULTILINE,
    ),
    "hardcoded_colors": re.compile(
        r"\b(?:Color\s*\(\s*0x[0-9a-fA-F]{6,8}\s*\)|Colors\.[A-Za-z_]\w*)"
    ),
    "hardcoded_dimensions": re.compile(
        r"\b(?:SizedBox\s*\(\s*(?:width|height)\s*:\s*|"
        r"EdgeInsets\.(?:all|only|symmetric)\s*\(|"
        r"BorderRadius\.(?:circular|all)\s*\(|"
        r"fontSize\s*:\s*|(?:width|height)\s*:\s*)"
        r"\d+(?:\.\d+)?(?:\.w|\.h|\.r|\.sp)?"
    ),
    "set_state": re.compile(r"\bsetState\s*\("),
    "value_notifier": re.compile(r"\bValueNotifier\s*<|\bValueListenableBuilder\s*<"),
    "private_widget_builders": re.compile(r"\bWidget\s+_[A-Za-z]\w*\s*\("),
    "view_logic_candidates": re.compile(
        r"\b(?:Future\s*<|Future\b|async\b|await\b|Dio\b|Repository\b|UseCase\b|"
        r"try\s*\{|catch\s*\(|jsonDecode\b|SharedPreferences\b|Hive\b|"
        r"DateTime\.now\b|double\.tryParse\b|int\.tryParse\b)"
    ),
}

def run_cmd(cmd: list[str], cwd: Path, log: list[dict], allow_failure: bool = False) -> int:
    print("\n>", " ".join(cmd))
    p = subprocess.run(cmd, cwd=cwd, text=True)
    log.append({"command": cmd, "exit_code": p.returncode})
    if p.returncode and not allow_failure:
        raise RuntimeError(f"Command failed with exit code {p.returncode}: {' '.join(cmd)}")
    return p.returncode

def git(project: Path, *args: str) -> str:
    p = subprocess.run(
        ["git", *args], cwd=project, text=True,
        stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    )
    if p.returncode:
        raise RuntimeError(p.stderr.strip() or "Git command failed")
    return p.stdout.strip()

def iter_files(root: Path) -> Iterable[Path]:
    for current, dirs, names in os.walk(root):
        dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
        for name in names:
            p = Path(current) / name
            if p.suffix.lower() in TEXT_SUFFIXES:
                yield p

def dart_files(project: Path) -> list[Path]:
    return [p for p in iter_files(project) if p.suffix == ".dart"]

def create_backup(project: Path) -> Path:
    stamp = dt.datetime.now().strftime("%Y%m%d_%H%M%S")
    backup_dir = project / ".mizan_refactor_backup"
    backup_dir.mkdir(parents=True, exist_ok=True)
    backup = backup_dir / f"before_refactor_{stamp}.zip"
    with zipfile.ZipFile(backup, "w", zipfile.ZIP_DEFLATED) as z:
        for current, dirs, names in os.walk(project):
            dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
            for name in names:
                p = Path(current) / name
                if p == backup:
                    continue
                try:
                    z.write(p, p.relative_to(project).as_posix())
                except (OSError, ValueError):
                    pass
    return backup

def read_text(path: Path) -> str | None:
    try:
        return path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        return None

def update_references(project: Path, old_rel: str, new_rel: str) -> list[str]:
    changed = []
    old_no_lib = old_rel.removeprefix("lib/")
    new_no_lib = new_rel.removeprefix("lib/")
    for p in dart_files(project):
        if p.name.endswith(GENERATED_SUFFIXES):
            continue
        source = read_text(p)
        if source is None:
            continue
        updated = source.replace(old_rel, new_rel).replace(old_no_lib, new_no_lib)
        if updated != source:
            p.write_text(updated, encoding="utf-8", newline="")
            changed.append(p.relative_to(project).as_posix())
    return changed

def apply_path_renames(project: Path, report: dict) -> None:
    results = []
    # Deepest paths first so a file inside a renamed directory is not processed twice.
    for old_s, new_s in sorted(PATH_RENAMES.items(), key=lambda x: len(x[0]), reverse=True):
        old = project / old_s
        new = project / new_s
        if not old.exists():
            continue
        if new.exists():
            raise RuntimeError(f"Cannot rename; destination already exists: {new_s}")
        new.parent.mkdir(parents=True, exist_ok=True)
        old.rename(new)
        changed_refs = update_references(project, old_s, new_s)
        results.append({
            "from": old_s,
            "to": new_s,
            "updated_reference_files": changed_refs,
        })
    report["path_renames"] = results

def organize_flat_domain_models(project: Path, report: dict) -> None:
    model_root = project / "lib/domain/model"
    if not model_root.exists():
        report["model_moves"] = []
        return

    moves = []
    # Only direct-child model source files are moved. Existing feature folders stay intact.
    sources = [
        p for p in model_root.glob("*.dart")
        if not p.name.endswith(GENERATED_SUFFIXES)
        and not p.name.endswith(".mocks.dart")
    ]
    for source in sorted(sources):
        stem = source.stem
        target_dir = model_root / stem
        target = target_dir / source.name
        if target.exists():
            continue
        companions = [source]
        for suffix in (".freezed.dart", ".g.dart"):
            companion = source.with_name(stem + suffix)
            if companion.exists():
                companions.append(companion)

        target_dir.mkdir(parents=True, exist_ok=True)
        old_rel_base = source.relative_to(project).as_posix()
        new_rel_base = target.relative_to(project).as_posix()

        for item in companions:
            dest = target_dir / item.name
            if dest.exists():
                raise RuntimeError(f"Model companion destination exists: {dest}")
            item.rename(dest)

        # Rewrite import/export/part references throughout Dart source files.
        old_dir_prefix = source.parent.relative_to(project).as_posix() + "/"
        new_dir_prefix = target_dir.relative_to(project).as_posix() + "/"
        old_stem_path = old_dir_prefix + source.name
        new_stem_path = new_dir_prefix + source.name
        ref_changes = []
        for p in dart_files(project):
            if p.name.endswith(GENERATED_SUFFIXES):
                continue
            content = read_text(p)
            if content is None:
                continue
            updated = content.replace(old_stem_path, new_stem_path)
            if updated != content:
                p.write_text(updated, encoding="utf-8", newline="")
                ref_changes.append(p.relative_to(project).as_posix())

        moves.append({
            "from": old_rel_base,
            "to": new_rel_base,
            "companions": [x.name for x in companions if x != source],
            "updated_reference_files": sorted(set(ref_changes)),
        })

    report["model_moves"] = moves

def audit_project(project: Path) -> dict:
    result = {
        "ui_files": [],
        "large_views": [],
        "hardcoded_counts": {},
        "logic_candidates": [],
        "widget_extraction_candidates": [],
        "naming_candidates": [],
    }
    counts = {k: 0 for k in UI_LITERAL_PATTERNS}
    for p in dart_files(project):
        rel = p.relative_to(project).as_posix()
        if not rel.startswith("lib/presentation/") or p.name.endswith(GENERATED_SUFFIXES):
            continue
        src = read_text(p)
        if src is None:
            continue
        line_count = src.count("\n") + 1
        matches = {}
        for key, pattern in UI_LITERAL_PATTERNS.items():
            found = list(pattern.finditer(src))
            counts[key] += len(found)
            if found:
                matches[key] = len(found)
        if matches:
            result["ui_files"].append({"file": rel, "lines": line_count, "matches": matches})
        if line_count >= 600:
            result["large_views"].append({"file": rel, "lines": line_count})
        if matches.get("view_logic_candidates", 0) >= 3 or matches.get("set_state", 0):
            result["logic_candidates"].append({
                "file": rel,
                "lines": line_count,
                "logic_markers": matches.get("view_logic_candidates", 0),
                "set_state_calls": matches.get("set_state", 0),
                "value_notifier_markers": matches.get("value_notifier", 0),
            })
        if matches.get("private_widget_builders", 0):
            result["widget_extraction_candidates"].append({
                "file": rel,
                "private_widget_builders": matches["private_widget_builders"],
            })
    result["hardcoded_counts"] = counts

    for p in iter_files(project):
        name = p.name.lower()
        if any(x in name for x in ("trasaction", "randrer", "mappr", "funcation")):
            result["naming_candidates"].append(p.relative_to(project).as_posix())
    return result

def write_reports(project: Path, report: dict) -> tuple[Path, Path]:
    stamp = dt.datetime.now().strftime("%Y%m%d_%H%M%S")
    json_path = project / f"mizan_full_refactor_report_{stamp}.json"
    md_path = project / f"mizan_full_refactor_report_{stamp}.md"
    report["finished_at"] = dt.datetime.now().isoformat(timespec="seconds")
    json_path.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")

    a = report.get("audit", {})
    lines = [
        "# Mizan Full Refactor Report",
        "",
        f"- Branch: `{report.get('branch', 'unknown')}`",
        f"- Backup: `{report.get('backup', 'not created')}`",
        "",
        "## Automated changes",
        f"- Corrected paths: {len(report.get('path_renames', []))}",
        f"- Domain model files reorganized: {len(report.get('model_moves', []))}",
        "",
        "## UI audit",
        "| Finding | Count |",
        "|---|---:|",
    ]
    for k, v in a.get("hardcoded_counts", {}).items():
        lines.append(f"| `{k}` | {v} |")
    lines += ["", "## Large presentation files"]
    for item in a.get("large_views", []):
        lines.append(f"- `{item['file']}` — {item['lines']} lines")
    lines += ["", "## Views requiring logic review"]
    for item in a.get("logic_candidates", []):
        lines.append(
            f"- `{item['file']}` — logic markers: {item['logic_markers']}, "
            f"setState: {item['set_state_calls']}, ValueNotifier: {item['value_notifier_markers']}"
        )
    lines += ["", "## Widget extraction candidates"]
    for item in a.get("widget_extraction_candidates", []):
        lines.append(f"- `{item['file']}` — {item['private_widget_builders']} private builder methods")
    lines += [
        "",
        "## Important",
        "This report is a static audit, not proof that every issue is fixed. "
        "Business-logic migration and stateful widget extraction are intentionally "
        "not guessed by regex. Review the candidates and refactor them with lifecycle "
        "and behavior tests.",
        "",
    ]
    md_path.write_text("\n".join(lines), encoding="utf-8")
    return json_path, md_path

def main() -> int:
    parser = argparse.ArgumentParser(description="Mizan project-wide refactor runner")
    parser.add_argument("--project", required=True, help="Local path to Mizan Flutter project")
    parser.add_argument("--dry-run", action="store_true", help="Audit only; do not modify project")
    parser.add_argument("--apply", action="store_true", help="Apply deterministic refactors")
    parser.add_argument("--allow-dirty", action="store_true", help="Allow existing uncommitted changes")
    parser.add_argument("--skip-build-runner", action="store_true")
    parser.add_argument("--skip-tests", action="store_true")
    parser.add_argument("--no-commands", action="store_true", help="Do not run format/analyze/tests")
    args = parser.parse_args()

    project = Path(args.project).expanduser().resolve()
    if not project.is_dir() or not (project / "pubspec.yaml").is_file():
        print("ERROR: --project must point to a Flutter project containing pubspec.yaml")
        return 2
    if not args.apply and not args.dry_run:
        print("Choose --dry-run first, then --apply to make changes.")
        return 2

    report = {
        "project": str(project),
        "started_at": dt.datetime.now().isoformat(timespec="seconds"),
        "automated_scope": [
            "confirmed typo path fixes",
            "domain model + generated companion grouping",
            "presentation hardcode and architecture audit",
            "format/build_runner/analyze/test pipeline",
        ],
        "commands": [],
    }

    try:
        branch = git(project, "branch", "--show-current")
        report["branch"] = branch
        print(f"Current branch: {branch}")
        if branch.lower() in {"main", "master"}:
            raise RuntimeError("رفض التنفيذ: انت على main/master. انتقل لفرع العمل أولاً.")
        dirty = git(project, "status", "--porcelain")
        if dirty and not args.allow_dirty:
            raise RuntimeError(
                "Working tree فيه تعديلات غير محفوظة. اعمل commit أو stash، "
                "أو استخدم --allow-dirty بعد مراجعتها."
            )

        report["audit_before"] = audit_project(project)
        print("Audit complete.")
        print("Large views:", len(report["audit_before"]["large_views"]))
        print("Views with logic candidates:", len(report["audit_before"]["logic_candidates"]))
        print("Hardcode markers:", report["audit_before"]["hardcoded_counts"])

        if args.dry_run:
            print("\nDRY RUN: لم يتم تعديل أي ملف.")
            report_path, md_path = write_reports(project, {
                **report, "audit": report["audit_before"], "dry_run": True
            })
            print("Reports:", report_path, md_path)
            return 0

        backup = create_backup(project)
        report["backup"] = str(backup)
        print("Backup:", backup)

        apply_path_renames(project, report)
        organize_flat_domain_models(project, report)
        report["audit_after"] = audit_project(project)

        if not args.no_commands:
            run_cmd(["dart", "format", "lib", "test"], project, report["commands"])
            if not args.skip_build_runner:
                run_cmd(
                    ["dart", "run", "build_runner", "build", "--delete-conflicting-outputs"],
                    project, report["commands"]
                )
            run_cmd(["flutter", "analyze"], project, report["commands"])
            if not args.skip_tests and (project / "test").exists():
                run_cmd(["flutter", "test"], project, report["commands"], allow_failure=True)

        report_path, md_path = write_reports(project, {
            **report, "audit": report["audit_after"], "dry_run": False
        })
        print("\nFinished deterministic refactor steps.")
        print("JSON report:", report_path)
        print("Markdown report:", md_path)
        print("\nNOTE: Logic migration and widget extraction are reported for safe, feature-by-feature implementation.")
        return 0

    except Exception as exc:
        report["error"] = str(exc)
        report["failed_at"] = dt.datetime.now().isoformat(timespec="seconds")
        try:
            (project / "mizan_refactor_failed.json").write_text(
                json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8"
            )
        except OSError:
            pass
        print("\nSTOPPED SAFELY:", exc)
        print("راجع mizan_refactor_failed.json لو اتكتب.")
        return 1

if __name__ == "__main__":
    raise SystemExit(main())
