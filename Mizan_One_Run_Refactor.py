#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Mizan one-run, guarded Flutter refactor.

Run from the Flutter project root:
    python Mizan_One_Run_Refactor.py

Optional:
    python Mizan_One_Run_Refactor.py --dry-run
    python Mizan_One_Run_Refactor.py --root D:\\mizan_app\\mizan
    python Mizan_One_Run_Refactor.py --restore

The script makes a timestamped backup before writing. It only applies source
transformations whose expected source shape matches exactly. It never guesses
at business logic or silently rewrites unknown Cubits.
"""
from __future__ import annotations
import argparse
import datetime as dt
import difflib
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

BACKUP_DIR = ".mizan_one_run_backup"
REPORT = "mizan_one_run_report.md"
LOGIC_REPORT = "mizan_logic_review.md"


def say(msg: str) -> None:
    print(msg, flush=True)


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8-sig")


def write(path: Path, value: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(value, encoding="utf-8", newline="")


def run(cmd: list[str], root: Path, timeout: int = 1800) -> tuple[int, str]:
    try:
        p = subprocess.run(cmd, cwd=root, text=True, encoding="utf-8", errors="replace",
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout,
                           shell=False)
        return p.returncode, p.stdout
    except FileNotFoundError:
        return 127, f"Command not found: {cmd[0]}"
    except subprocess.TimeoutExpired as e:
        out = e.stdout or ""
        if isinstance(out, bytes): out = out.decode("utf-8", "replace")
        return 124, str(out) + "\nCommand timed out."


def backup_files(root: Path, files: list[Path], stamp: str) -> Path:
    dest = root / BACKUP_DIR / stamp
    for f in files:
        if f.exists():
            target = dest / f.relative_to(root)
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(f, target)
    return dest


def restore_latest(root: Path) -> int:
    base = root / BACKUP_DIR
    if not base.exists():
        say("مفيش Backup لاسترجاعه.")
        return 1
    versions = sorted([p for p in base.iterdir() if p.is_dir()], key=lambda p: p.name)
    if not versions:
        say("مفيش Backup لاسترجاعه.")
        return 1
    src = versions[-1]
    restored = 0
    for f in src.rglob("*"):
        if f.is_file():
            rel = f.relative_to(src)
            target = root / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(f, target)
            restored += 1
    say(f"تم استرجاع {restored} ملف من: {src}")
    return 0


def replace_once(source: str, old: str, new: str, label: str) -> tuple[str, bool, str]:
    count = source.count(old)
    if count == 1:
        return source.replace(old, new, 1), True, f"تم: {label}"
    if count == 0:
        # Idempotence: recognize the already-applied form.
        if new and new in source:
            return source, False, f"موجود بالفعل: {label}"
        if not new:
            return source, False, f"موجود بالفعل: {label}"
        return source, False, f"موجود بالفعل أو شكل الملف مختلف: {label}"
    return source, False, f"تخطّي آمن: {label} (التطابق ظهر {count} مرات)"


def refactor_home_view(src: str) -> tuple[str, list[str]]:
    notes: list[str] = []
    old_imports = [
        "import 'package:mizan/presentation/get_profile/cubit/get_profile_cubit.dart';\n",
        "import 'package:mizan/presentation/statistics/cubit/statistics_cubit.dart';\n",
        "import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart';\n",
    ]
    for imp in old_imports:
        src = src.replace(imp, "")
    old_state = """  late final NotificationsCubit _notificationsCubit;
  late final GetProfileCubit _profileCubit;
"""
    src, ok, msg = replace_once(src, old_state, "  late final NotificationsCubit _notificationsCubit;\n", "HomeView state fields")
    notes.append(msg)
    old_init = """    // لو الـ splash ما جابش البروفايل (فشل/timeout) نجيبه هنا تلقائياً.
    _profileCubit = getIt<GetProfileCubit>();
    if (_profileCubit.state.data == null) _profileCubit.getProfile();
"""
    src, ok, msg = replace_once(src, old_init, "", "نقل تهيئة Profile إلى نطاقه المحلي")
    notes.append(msg)
    old_build = """  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    return MultiBlocProvider(
      providers: <BlocProvider<StateStreamableSource<Object?>>>[
        // GetProfileCubit lazySingleton: .value عشان الـ widget ما يقفلوش.
        BlocProvider<GetProfileCubit>.value(value: _profileCubit),
        BlocProvider<StatisticsCubit>(
          create: (_) => getIt<StatisticsCubit>()
            ..getMonthlyStatistics(now.year.toString(), now.month.toString()),
        ),
        BlocProvider<GetListTransactionCubit>(
          create: (_) =>
              getIt<GetListTransactionCubit>()..getListTransactions(),
        ),
        BlocProvider<HomeTabCubit>(create: (_) => HomeTabCubit()),
        BlocProvider<NotificationsCubit>.value(value: _notificationsCubit),
      ],
      child: const _HomeScreen(),
    );
  }
"""
    new_build = """  @override
  Widget build(BuildContext context) {
    // كل Cubit له نطاق واضح داخل Home.
    // HomeTabCubit يخص التنقل فقط، والإشعارات مطلوبة في Header والـ Drawer.
    return BlocProvider<NotificationsCubit>.value(
      value: _notificationsCubit,
      child: BlocProvider<HomeTabCubit>(
        create: (_) => HomeTabCubit(),
        child: const _HomeScreen(),
      ),
    );
  }
"""
    src, ok, msg = replace_once(src, old_build, new_build, "إلغاء MultiBlocProvider من HomeView")
    notes.append(msg)
    return src, notes


def refactor_dashboard(src: str) -> tuple[str, list[str]]:
    notes: list[str] = []
    # Add DI import only once.
    if "package:mizan/app/di/di.dart" not in src:
        anchor = "import 'package:flutter_bloc/flutter_bloc.dart';\n"
        src, ok, msg = replace_once(src, anchor, anchor + "import 'package:mizan/app/di/di.dart';\n", "إضافة DI إلى HomeDashboardTab")
        notes.append(msg)
    if "import 'dart:async';" not in src:
        src = "import 'dart:async';\n" + src
    old_class = """class HomeDashboardTab extends StatelessWidget {
  const HomeDashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
"""
    new_class = """class HomeDashboardTab extends StatefulWidget {
  const HomeDashboardTab({super.key});

  @override
  State<HomeDashboardTab> createState() => _HomeDashboardTabState();
}

class _HomeDashboardTabState extends State<HomeDashboardTab> {
  late final GetProfileCubit _profileCubit;
  late final StatisticsCubit _statisticsCubit;
  late final GetListTransactionCubit _transactionsCubit;

  @override
  void initState() {
    super.initState();
    _profileCubit = getIt<GetProfileCubit>();
    _statisticsCubit = getIt<StatisticsCubit>();
    _transactionsCubit = getIt<GetListTransactionCubit>();

    if (_profileCubit.state.data == null) _profileCubit.getProfile();
    final DateTime now = DateTime.now();
    _statisticsCubit.getMonthlyStatistics(now.year.toString(), now.month.toString());
    _transactionsCubit.getListTransactions();
  }

  @override
  void dispose() {
    // الـ ProfileCubit singleton تابع للتطبيق ولا يتم إغلاقه هنا.
    unawaited(_statisticsCubit.close());
    unawaited(_transactionsCubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
"""
    src, ok, msg = replace_once(src, old_class, new_class, "تحويل HomeDashboardTab إلى Stateful لإدارة Cubits محلياً")
    notes.append(msg)

    old_refresh = """          final DateTime now = DateTime.now();
          await Future.wait(<Future<void>>[
            context.read<GetProfileCubit>().getProfile(silent: true),
            context.read<StatisticsCubit>().getMonthlyStatistics(
              now.year.toString(),
              now.month.toString(),
              silent: true,
            ),
            context.read<GetListTransactionCubit>().getListTransactions(
              silent: true,
            ),
          ]);
"""
    new_refresh = """          final DateTime now = DateTime.now();
          await Future.wait(<Future<void>>[
            _profileCubit.getProfile(silent: true),
            _statisticsCubit.getMonthlyStatistics(
              now.year.toString(),
              now.month.toString(),
              silent: true,
            ),
            _transactionsCubit.getListTransactions(silent: true),
          ]);
"""
    src, ok, msg = replace_once(src, old_refresh, new_refresh, "توصيل RefreshIndicator بمراجع Cubits المحلية")
    notes.append(msg)

    # Localize each BlocProvider around only its own BlocBuilder.
    profile_start = """              BlocBuilder<GetProfileCubit, GetProfileState>(
"""
    profile_end = """              ),

              SizedBox(height: AppSize.s14.h),

              // 2 & 3 & 4.
"""
    # More stable narrow replacement: wrap the complete profile builder using
    # exact start/end markers and balanced parentheses.
    src, changed, msg = wrap_builder(src, "GetProfileCubit", "_profileCubit", "نطاق GetProfileCubit حول Header فقط")
    notes.append(msg)
    src, changed, msg = wrap_builder(src, "StatisticsCubit", "_statisticsCubit", "نطاق StatisticsCubit حول قسم الإحصائيات فقط")
    notes.append(msg)
    src, changed, msg = wrap_builder(src, "GetListTransactionCubit", "_transactionsCubit", "نطاق GetListTransactionCubit حول آخر العمليات فقط")
    notes.append(msg)
    return src, notes


def wrap_builder(src: str, cubit: str, field: str, label: str) -> tuple[str, bool, str]:
    marker = f"BlocBuilder<{cubit},"
    if f"BlocProvider<{cubit}>.value(\n                value: {field}," in src:
        return src, False, f"موجود بالفعل: {label}"
    start = src.find(marker)
    if start < 0:
        return src, False, f"تخطّي آمن: لم أجد BlocBuilder الخاص بـ {cubit}"
    # Find builder's opening paren, then balance parentheses while ignoring
    # Dart strings/comments sufficiently for this known widget expression.
    open_paren = src.find("(", start)
    end = find_matching(src, open_paren, "(", ")")
    if end < 0:
        return src, False, f"تخطّي آمن: لم أستطع تحديد نهاية BlocBuilder الخاص بـ {cubit}"
    indent = src[src.rfind("\n", 0, start) + 1:start]
    wrapped = (f"BlocProvider<{cubit}>.value(\n"
               f"{indent}  value: {field},\n"
               f"{indent}  child: {src[start:end+1]},\n"
               f"{indent})")
    return src[:start] + wrapped + src[end+1:], True, f"تم: {label}"


def find_matching(s: str, start: int, opening: str, closing: str) -> int:
    if start < 0: return -1
    depth = 0
    quote = None
    triple = False
    line_comment = False
    block_comment = False
    i = start
    while i < len(s):
        c = s[i]
        n = s[i+1] if i+1 < len(s) else ""
        if line_comment:
            if c == "\n": line_comment = False
            i += 1; continue
        if block_comment:
            if c == "*" and n == "/": block_comment = False; i += 2; continue
            i += 1; continue
        if quote:
            if c == "\\": i += 2; continue
            if triple:
                if s[i:i+3] == quote*3: quote = None; triple = False; i += 3; continue
            elif c == quote: quote = None
            i += 1; continue
        if c == "/" and n == "/": line_comment = True; i += 2; continue
        if c == "/" and n == "*": block_comment = True; i += 2; continue
        if c in "'\"":
            if s[i:i+3] == c*3: quote = c; triple = True; i += 3; continue
            quote = c; i += 1; continue
        if c == opening: depth += 1
        elif c == closing:
            depth -= 1
            if depth == 0: return i
        i += 1
    return -1


def remove_other_multi_providers(root: Path, changed: dict[Path, str], notes: list[str]) -> None:
    conversions = {
        "lib/presentation/assistant/view/assistant_chat_view.dart": (
            """    return MultiBlocProvider(\n      providers: <BlocProvider<dynamic>>[\n        BlocProvider<AssistantChatCubit>(\n          create: (_) => getIt<AssistantChatCubit>()..ensureSession(),\n        ),\n        BlocProvider<AssistantVoiceCubit>(\n          create: (_) => getIt<AssistantVoiceCubit>(),\n        ),\n      ],\n      child: const _AssistantChatScreen(),\n    );""",
            """    return BlocProvider<AssistantChatCubit>(\n      create: (_) => getIt<AssistantChatCubit>()..ensureSession(),\n      child: BlocProvider<AssistantVoiceCubit>(\n        create: (_) => getIt<AssistantVoiceCubit>(),\n        child: const _AssistantChatScreen(),\n      ),\n    );""",
            "تحويل Providers شاشة المساعد إلى BlocProvider متداخلين"),
        "lib/presentation/get_profile/get_profile.dart": (
            """    return MultiBlocProvider(\n      providers: <BlocProvider<StateStreamableSource<Object?>>>[\n        BlocProvider<GetProfileCubit>.value(\n          value: getIt<GetProfileCubit>()..getProfile(),\n        ),\n        BlocProvider<LogoutCubit>(\n          create: (BuildContext context) => getIt<LogoutCubit>(),\n        ),\n      ],\n      child: const _GetProfileScreen(),\n    );""",
            """    return BlocProvider<GetProfileCubit>.value(\n      value: getIt<GetProfileCubit>()..getProfile(),\n      child: BlocProvider<LogoutCubit>(\n        create: (BuildContext context) => getIt<LogoutCubit>(),\n        child: const _GetProfileScreen(),\n      ),\n    );""",
            "تحويل Providers شاشة Profile إلى BlocProvider متداخلين"),
        "lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart": (
            """    return MultiBlocProvider(\n      providers: [\n        BlocProvider<GetListVoiceNotesCubit>(\n          create: (_) => getIt<GetListVoiceNotesCubit>()..getListVoiceNotes(),\n        ),\n        BlocProvider<VoiceNotesSummaryCubit>(\n          create: (_) => getIt<VoiceNotesSummaryCubit>()..getSummary(),\n        ),\n      ],\n      child: const _GetVoiceNoteScreen(),\n    );""",
            """    return BlocProvider<GetListVoiceNotesCubit>(\n      create: (_) => getIt<GetListVoiceNotesCubit>()..getListVoiceNotes(),\n      child: BlocProvider<VoiceNotesSummaryCubit>(\n        create: (_) => getIt<VoiceNotesSummaryCubit>()..getSummary(),\n        child: const _GetVoiceNoteScreen(),\n      ),\n    );""",
            "تحويل Providers شاشة Voice Notes إلى BlocProvider متداخلين"),
    }
    for rel, (old, new, label) in conversions.items():
        path = root / rel
        if not path.exists():
            notes.append(f"تخطّي آمن: الملف غير موجود: {rel}")
            continue
        current = changed.get(path, read(path))
        updated, ok, msg = replace_once(current, old, new, label)
        if ok:
            changed[path] = updated
        elif "MultiBlocProvider" not in current:
            msg = f"موجود بالفعل: {label}"
        notes.append(msg)


def add_repaint_boundaries(src: str) -> tuple[str, list[str]]:
    notes = []
    # Keep each of the five recent-transaction tiles isolated from neighboring
    # tile painting. No nested scrolling or shrinkWrap is introduced.
    old = """                  (GetListTransactionsModel tx) =>
                      TransactionItemTile(transaction: tx),
"""
    new = """                  (GetListTransactionsModel tx) => RepaintBoundary(
                    child: TransactionItemTile(transaction: tx),
                  ),
"""
    src, ok, msg = replace_once(src, old, new, "عزل رسم كل TransactionItemTile داخل RepaintBoundary")
    notes.append(msg)
    return src, notes


def audit_project(root: Path) -> tuple[list[str], list[str]]:
    findings: list[str] = []
    logic: list[str] = []
    lib = root / "lib"
    if not lib.exists(): return ["لم يتم العثور على lib/"], []
    for p in sorted(lib.rglob("*.dart")):
        if any(x in p.name for x in (".g.dart", ".freezed.dart", ".config.dart", ".mocks.dart")):
            continue
        try: s = read(p)
        except Exception: continue
        rel = p.relative_to(root).as_posix()
        if "MultiBlocProvider" in s:
            findings.append(f"- `{rel}`: ما زال يحتوي MultiBlocProvider")
        if rel.startswith("lib/presentation/"):
            patterns = [("setState", r"\bsetState\s*\("), ("async/await", r"\b(?:async|await)\b"),
                        ("DateTime.now", r"\bDateTime\.now\s*\("), ("getIt", r"\bgetIt\s*[<(]"),
                        ("data transform", r"\.(?:where|fold|reduce|firstWhere|sort|map|toList|toStringAsFixed)\s*\(")]
            for label, rx in patterns:
                for m in re.finditer(rx, s):
                    line = s.count("\n", 0, m.start()) + 1
                    logic.append(f"- `{rel}:{line}`: `{label}` — مراجعة بشرية مطلوبة؛ لا أنقلها آلياً بدون فهم السلوك.")
        if re.search(r"\b(Timer|StreamSubscription)\b", s) and "Cubit" in p.name:
            close = re.search(r"Future\s*<\s*void\s*>\s+close\s*\([^)]*\)[^{]*\{", s)
            body = s[close.end():find_matching(s, close.end()-1, "{", "}")] if close else ""
            if not close or "cancel(" not in body:
                findings.append(f"- `{rel}`: Timer/StreamSubscription محتمل بدون cancel واضح داخل close().")
        if "AnimationController" in s and "State<" in s and "dispose()" not in s:
            findings.append(f"- `{rel}`: AnimationController موجود ولا يظهر dispose() — راجع دورة الحياة.")
        if re.search(r"await\b[\s\S]{0,500}\bemit\s*\(", s) and "isClosed" not in s:
            findings.append(f"- `{rel}`: احتمال emit بعد await بدون فحص isClosed؛ راجع كل method يدوياً.")
    return findings, logic


def main() -> int:
    ap = argparse.ArgumentParser(description="Mizan guarded one-run refactor")
    ap.add_argument("--root", default=".", help="Flutter project root (default: current directory)")
    ap.add_argument("--dry-run", action="store_true", help="Preview only; do not write files")
    ap.add_argument("--restore", action="store_true", help="Restore the most recent backup")
    ap.add_argument("--skip-checks", action="store_true", help="Do not run dart format/build_runner/analyze")
    args = ap.parse_args()
    root = Path(args.root).resolve()
    if not (root / "pubspec.yaml").exists():
        say("خطأ: مش لاقي pubspec.yaml. افتح Terminal داخل جذر مشروع Mizan أو استخدم --root.")
        return 2
    if args.restore: return restore_latest(root)

    targets = [root / "lib/presentation/home/home_view.dart",
               root / "lib/presentation/home/widgets/home_dashboard_tab.dart",
               root / "lib/presentation/home/widgets/recent_transactions_section.dart",
               root / "lib/presentation/assistant/view/assistant_chat_view.dart",
               root / "lib/presentation/get_profile/get_profile.dart",
               root / "lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart"]
    missing = [p for p in targets if not p.exists()]
    if missing:
        say("النسخة دي لا تطابق بنية ملفات Mizan المتوقعة؛ لم يتم تعديل أي ملف:")
        for p in missing: say(f"  - {p.relative_to(root)}")
        return 3

    originals = {p: read(p) for p in targets}
    changed: dict[Path, str] = dict(originals)
    notes: list[str] = []
    changed[targets[0]], n = refactor_home_view(originals[targets[0]]); notes.extend(n)
    changed[targets[1]], n = refactor_dashboard(originals[targets[1]]); notes.extend(n)
    changed[targets[2]], n = add_repaint_boundaries(originals[targets[2]]); notes.extend(n)
    remove_other_multi_providers(root, changed, notes)

    # Refuse to write a partial Home refactor: all required scoped-provider
    # transformations must have succeeded or already be present.
    required = ["إلغاء MultiBlocProvider من HomeView", "نطاق GetProfileCubit حول Header فقط",
                "نطاق StatisticsCubit حول قسم الإحصائيات فقط",
                "نطاق GetListTransactionCubit حول آخر العمليات فقط"]
    failures = [x for x in notes if any(k in x for k in required) and not x.startswith("تم:") and not x.startswith("موجود بالفعل:")]
    if failures:
        say("لم أكتب أي تعديل لأن شكل الملفات اختلف عن المتوقع. دي أسباب التوقف:")
        for x in failures: say("  - " + x)
        say("ابعتلي الملفات الحالية بدل ما نغامر بتعديل ناقص.")
        return 4

    diffs = []
    for p in targets:
        if changed[p] != originals[p]:
            diffs.append(f"### {p.relative_to(root).as_posix()}\n```diff\n" +
                         "".join(difflib.unified_diff(originals[p].splitlines(True), changed[p].splitlines(True),
                                                     fromfile="before", tofile="after")) + "```\n")
    if args.dry_run:
        say("DRY-RUN: مفيش ملفات اتكتبت. التعديلات المقترحة:")
        for x in notes: say("  - " + x)
        say(f"عدد الملفات التي ستتغير: {len(diffs)}")
        return 0

    stamp = dt.datetime.now().strftime("%Y%m%d_%H%M%S")
    backup = backup_files(root, targets, stamp)
    for p in targets:
        if changed[p] != originals[p]: write(p, changed[p])
    say(f"Backup محفوظ: {backup.relative_to(root)}")
    for x in notes: say("  - " + x)

    # Format only files touched by this script.
    touched = [str(p.relative_to(root)) for p in targets if changed[p] != originals[p]]
    checks: list[tuple[str, int, str]] = []
    if touched and not args.skip_checks:
        code, out = run(["dart", "format", *touched], root, 300)
        checks.append(("dart format", code, out))
        # No model/JSON/Freezed source is changed by this patch, so build_runner
        # is intentionally not run; it would only add unnecessary generated-file churn.
        code, out = run(["flutter", "analyze"], root, 1800)
        checks.append(("flutter analyze", code, out))

    findings, logic = audit_project(root)
    report = ["# Mizan One-Run Refactor Report", "", f"- Date: {dt.datetime.now().isoformat(timespec='seconds')}",
              f"- Backup: `{backup.relative_to(root).as_posix()}`", f"- Files changed: {len(touched)}", "",
              "## Applied / skipped operations", *[f"- {x}" for x in notes], "", "## Validation"]
    if checks:
        for name, code, out in checks:
            report += [f"### {name} — exit code {code}", "```text", out[-12000:], "```", ""]
    else:
        report.append("Checks skipped by request.")
    report += ["## Remaining review findings", *(findings or ["- لا توجد ملاحظات آلية إضافية."]), "",
               "## Important performance note",
               "- RepaintBoundary يعزل الرسم فقط؛ لا يضمن اختفاء Raster/UI jank.",
               "- Home recent transactions تعرض 5 عناصر داخل Column؛ لا يوجد ListView داخلية متداخلة في هذا الملف.",
               "- يجب إعادة القياس على جهاز حقيقي بوضع profile أثناء idle والتمرير وRefreshIndicator.",
               "- السكربت لا يغيّر AnimationController durations أو curves تلقائياً لأن تغييرها قد يغيّر UX.", ""]
    write(root / REPORT, "\n".join(report))
    write(root / LOGIC_REPORT, "# Mizan Logic Review Tasks\n\n"
          "الملاحظات التالية مرشحات للمراجعة وليست إثباتاً أن كل سطر Business Logic. انقل كل حالة بعد تتبع المدخلات والمخرجات والحالات والأخطاء؛ لا تنقل UI formatting أو navigation أو animation lifecycle إلى Cubit.\n\n"
          + ("\n".join(logic) if logic else "لم يرصد الفاحص مؤشرات Logic مباشرة في ملفات presentation."))

    say("\nانتهى التنفيذ.")
    say(f"التقرير: {REPORT}")
    say(f"مراجعة الـ Logic: {LOGIC_REPORT}")
    if checks:
        failed = [x for x in checks if x[1] != 0]
        if failed:
            say("فيه خطوة تحقق فشلت. راجع التقرير قبل تشغيل التطبيق.")
            return 5
        say("dart format / flutter analyze انتهوا بدون exit code errors.")
    else:
        say("لم يتم تشغيل أدوات التحقق.")
    say("للتراجع عن آخر تنفيذ: python Mizan_One_Run_Refactor.py --restore")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
