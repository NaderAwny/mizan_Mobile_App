#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
mizan_refactor.py  -  project-wide Flutter clean-up tool (names, structure, widgets, hard-coded values, audit).

Run from the Flutter project root (next to pubspec.yaml):

  python mizan_refactor.py all                 # DRY-RUN of everything (nothing is written)
  python mizan_refactor.py all --apply         # do everything, one backup, then verify
  python mizan_refactor.py names|structure|widgets|text|hardcoded [--apply]   # one stage only
  python mizan_refactor.py audit               # read-only: refactor_report.md + logic_tasks.md
  python mizan_refactor.py verify              # imports exist / braces balance / no dangling _Private refs
  python mizan_refactor.py revert              # undo the last --apply (repeat to go further back)

After --apply:  dart run build_runner build --delete-conflicting-outputs ; dart fix --apply ; flutter analyze
"""
import argparse, bisect, difflib, json, os, posixpath, re, shutil, sys, time
from collections import defaultdict
from pathlib import Path
from urllib.parse import unquote

try:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")
except Exception:
    pass

BACKUP = ".mizan_refactor_backup"
GEN_SUFFIX = (".g.dart", ".freezed.dart", ".config.dart", ".mocks.dart", ".gr.dart")

# ============================ editable knowledge ==============================
FILE_TYPOS = [(r"randrer", "renderer"), (r"trasaction", "transaction"), (r"mappr", "mapper"),
              (r"funcation", "function"), (r"(?<![a-z])them(?=_|$)", "theme"), (r"statete", "state")]
IDENT_SUBS = [("Randrer", "Renderer"), ("randrer", "renderer"), ("Trasaction", "Transaction"),
              ("trasaction", "transaction"), ("popupErrorStatete", "popupErrorState"), ("funcation", "function")]
AR_TYPOS = {"البايانات": "البيانات", "خطاء": "خطأ", "الشخصى": "الشخصي", "جار تحميل": "جاري تحميل",
            "المعاملاة": "المعاملات", "اضافه": "إضافة", "اضافة": "إضافة"}
ALLOWED_SINGLETON_CUBITS = {"GetProfileCubit", "NotificationsCubit"}
KEEP_IN_VIEW = r"(Screen|View|Page)$"
GROUPS = [("voice_note", ["voice_note"]), ("assistant", ["assistant"]), ("installment", ["installment"]),
          ("statistic", ["statistic"]), ("notification", ["notification", "reminder", "device"]),
          ("contact", ["contact", "vip", "customer"]), ("profile", ["profile"]),
          ("auth", ["auth", "logout", "otp", "register", "user_type", "verify", "session"]),
          ("transaction", ["transaction", "trasaction"])]
GROUP_DIRS = ["lib/domain/use_case", "lib/domain/repository", "lib/data/data_source",
              "lib/data/repository_impl", "lib/data/mapper"]
STEM_FOLDER_DIRS = ["lib/domain/model", "lib/data/request"]
APP_GROUPS = {"di": ["di.dart", "app_module.dart"],
              "services": ["session_manager.dart", "data_refresh_manager.dart", "domain_text_normalizer.dart"],
              "utils": ["date_utils.dart", "extensions.dart", "funcation.dart", "function.dart", "app_logger.dart", "constants.dart"]}
WIDGET_BASES = ("StatelessWidget", "StatefulWidget", "ConsumerWidget", "ConsumerStatefulWidget", "HookWidget")
STATE_BASES = ("State", "ConsumerState")
NUM_CLASSES = {"Padding": ("AppPadding", "p"), "Margin": ("AppMargin", "m"), "Size": ("AppSize", "s"),
               "Radius": ("AppRadius", "r"), "Font": ("FontSize", "s"), "Elev": ("AppElevation", "e")}
NAMED_NUM = {"width": "Size", "height": "Size", "size": "Size", "strokeWidth": "Size", "thickness": "Size",
             "indent": "Size", "endIndent": "Size", "blurRadius": "Size", "spreadRadius": "Size",
             "radius": "Radius", "fontSize": "Font", "elevation": "Elev"}
COLORS_VALUES = {"white": "FFFFFFFF", "black": "FF000000", "transparent": "00000000", "red": "FFF44336",
                 "green": "FF4CAF50", "blue": "FF2196F3", "orange": "FFFF9800", "amber": "FFFFC107",
                 "yellow": "FFFFEB3B", "purple": "FF9C27B0", "teal": "FF009688", "pink": "FFE91E63",
                 "grey": "FF9E9E9E", "white70": "B3FFFFFF", "white54": "8AFFFFFF", "white60": "99FFFFFF",
                 "black54": "8A000000", "black87": "DD000000", "black45": "73000000", "black38": "61000000",
                 "black26": "42000000", "black12": "1F000000", "black87": "DD000000"}
RESERVED = set("abstract as assert async await break case catch class const continue default do else enum extends "
               "false final finally for if in is new null on rethrow return super switch this throw true try var "
               "void while with yield".split())


# ================================= helpers ====================================
def norm(p): return Path(os.path.normpath(str(p)))
def posix(p): return str(p).replace("\\", "/")
def is_generated(p): return str(p).endswith(GEN_SUFFIX)
def snake(n): return re.sub(r"(?<=[a-z0-9])(?=[A-Z])|(?<=[A-Z])(?=[A-Z][a-z])", "_", n).lower()
def camel(s):
    parts = [x for x in re.split(r"[_\W]+", s) if x]
    return (parts[0].lower() + "".join(x.capitalize() for x in parts[1:])) if parts else "x"
def pascal(s): return "".join(x.capitalize() for x in re.split(r"[_\W]+", s) if x)

def read_text(p):
    raw = Path(p).read_bytes().decode("utf-8")
    if raw.startswith("\ufeff"): raw = raw[1:]
    eol = "\r\n" if "\r\n" in raw else "\n"
    return raw.replace("\r\n", "\n"), eol

def apply_edits(text, edits):
    out, last, done = [], 0, []
    for s, e, r in sorted(edits, key=lambda x: (x[0], -x[1])):
        if s < last: continue
        out.append(text[last:s]); out.append(r); last = e; done.append((s, e, r))
    out.append(text[last:])
    return "".join(out), done


# ======================= lexer: mask comments & strings =======================
def scan(src):
    """masked has same length as src: comments and string *contents* blanked. lits=(start,end,content,has_interp)."""
    n = len(src); out = list(src); lits = []; stack = []; cur = None; mode = "code"; i = 0
    while i < n:
        c = src[i]
        if mode == "code":
            if c == "/" and i + 1 < n and src[i + 1] == "/":
                j = src.find("\n", i); j = n if j < 0 else j
                for k in range(i, j): out[k] = " "
                i = j; continue
            if c == "/" and i + 1 < n and src[i + 1] == "*":
                j = src.find("*/", i + 2); j = n if j < 0 else j + 2
                for k in range(i, j):
                    if out[k] != "\n": out[k] = " "
                i = j; continue
            raw = False; k = i
            if c == "r" and i + 1 < n and src[i + 1] in "'\"" and (i == 0 or not (src[i - 1].isalnum() or src[i - 1] == "_")):
                raw = True; k = i + 1
            if k < n and src[k] in "'\"":
                q = src[k]; triple = src.startswith(q * 3, k); cs = k + (3 if triple else 1)
                cur = {"q": q, "t": triple, "r": raw, "cs": cs, "interp": False, "s": i}
                i = cs; mode = "str"; continue
            if stack:
                if c == "{": stack[-1]["d"] += 1
                elif c == "}":
                    if stack[-1]["d"] == 0:
                        out[i] = " "; cur = stack.pop(); mode = "str"; i += 1; continue
                    stack[-1]["d"] -= 1
            i += 1; continue
        if not cur["r"] and c == "\\":
            out[i] = " "
            if i + 1 < n and out[i + 1] != "\n": out[i + 1] = " "
            i += 2; continue
        if not cur["r"] and c == "$" and i + 1 < n and src[i + 1] == "{":
            out[i] = out[i + 1] = " "; cur["interp"] = True; cur["d"] = 0
            stack.append(cur); cur = None; mode = "code"; i += 2; continue
        end = cur["q"] * (3 if cur["t"] else 1)
        if src.startswith(end, i):
            lits.append((cur["s"], i + len(end), src[cur["cs"]:i], cur["interp"]))
            i += len(end); mode = "code"; cur = None; continue
        if c == "\n" and not cur["t"]:
            mode = "code"; cur = None; i += 1; continue
        if c != "\n": out[i] = " "
        i += 1
    return "".join(out), lits

def match_pair(m, idx, o, c):
    d = 0
    for i in range(idx, len(m)):
        if m[i] == o: d += 1
        elif m[i] == c:
            d -= 1
            if d == 0: return i
    return len(m) - 1

def depth_map(m):
    d = 0; arr = [0] * (len(m) + 1)
    for i, ch in enumerate(m):
        arr[i] = d
        if ch == "{": d += 1
        elif ch == "}": d -= 1
    arr[len(m)] = d
    return arr


class Src:
    def __init__(self, path, root, text):
        self.path, self.text = path, text
        self.rel = posix(path.relative_to(root))
        self.masked, self.lits = scan(text)
        self.nl = [m.start() for m in re.finditer("\n", text)]
    def line(self, pos): return bisect.bisect_left(self.nl, pos) + 1
    def line_text(self, pos):
        i = bisect.bisect_left(self.nl, pos)
        s = self.nl[i - 1] + 1 if i > 0 else 0
        e = self.nl[i] if i < len(self.nl) else len(self.text)
        return self.text[s:e].strip()

CLASS_RE = re.compile(r"^(?:abstract\s+|final\s+|base\s+|sealed\s+|interface\s+|mixin\s+)*class\s+(\w+)([^{;]*)\{", re.M)

def parse_classes(s):
    m, t = s.masked, s.text; depth = depth_map(m); res = []
    for mm in CLASS_RE.finditer(m):
        if depth[mm.start()] != 0: continue
        end = match_pair(m, mm.end() - 1, "{", "}") + 1
        g = mm.group(2); em = re.search(r"\bextends\s+([\w.]+)\s*(?:<([^>{]*)>)?", g)
        before = t[:mm.start()].split("\n"); k = len(before) - 2; pos = mm.start()
        while k >= 0 and re.match(r"^\s*(//|/\*|\*|@\w+)", before[k]):
            pos -= len(before[k]) + 1; k -= 1
        res.append(dict(name=mm.group(1), extends=em.group(1) if em else None,
                        generic=(em.group(2) or "").strip() if em else "", start=mm.start(), hdr=pos, end=end))
    return res


# ================================ project =====================================
class Project:
    def __init__(self, root):
        self.root = norm(root.resolve()); self.lib = self.root / "lib"
        pub = (self.root / "pubspec.yaml").read_text(encoding="utf-8")
        m = re.search(r"^name:\s*(\w+)", pub, re.M); self.pkg = m.group(1) if m else "app"

DIRECTIVE = re.compile(r"^([ \t]*)(import|export|part[ \t]+of|part)([ \t]+)(['\"])([^'\"]+)\4", re.M)

class Workspace:
    def __init__(self, proj):
        self.p = proj; self.files = {}; self.eol = {}
        for d in (proj.lib, proj.root / "test"):
            if d.exists():
                for p in d.rglob("*.dart"):
                    p = norm(p); t, e = read_text(p); self.files[p] = t; self.eol[p] = e
        self.orig = dict(self.files); self.orig_eol = dict(self.eol)
        es = list(self.eol.values())
        self.default_eol = "\r\n" if es and es.count("\r\n") > len(es) / 2 else "\n"
        self.log = []

    def sources(self):
        out = []
        for p, t in sorted(self.files.items(), key=lambda x: str(x[0])):
            if is_generated(p) or not str(p).startswith(str(self.p.lib)): continue
            out.append(Src(p, self.p.root, t))
        return out

    def resolve(self, from_dir, spec):
        s = unquote(spec)
        if s.startswith("package:"):
            m = re.match(r"package:([^/]+)/(.*)", s)
            return (norm(self.p.lib / m.group(2)), "package") if m and m.group(1) == self.p.pkg else (None, None)
        if s.startswith("dart:") or "://" in s: return None, None
        return norm(from_dir / s), "relative"

    def spec_for(self, target, style, from_file):
        if style == "package": return "package:%s/%s" % (self.p.pkg, posix(target.relative_to(self.p.lib)))
        return posixpath.relpath(posix(target), posix(from_file.parent))

    def uses_package_style(self, text):
        return ("package:%s/" % self.p.pkg) in text

    def rewrite(self, text, f_old, f_new, moves):
        def repl(m):
            t, style = self.resolve(f_old.parent, m.group(5))
            if t is None: return m.group(0)
            tn = moves.get(t, t)
            if tn == t and f_new == f_old: return m.group(0)
            return m.group(1) + m.group(2) + m.group(3) + m.group(4) + self.spec_for(tn, style, f_new) + m.group(4)
        return DIRECTIVE.sub(repl, text)

    def apply_moves(self, moves):
        full = dict(moves)
        for old, new in moves.items():                      # carry generated companions
            if is_generated(old) or not old.name.endswith(".dart"): continue
            ob, nb = old.name[:-5], new.name[:-5]
            for suf in GEN_SUFFIX:
                oc = old.parent / (ob + suf)
                if oc in self.files and oc not in full: full[oc] = new.parent / (nb + suf)
        nf, ne = {}, {}
        for f, t in self.files.items():
            fn = full.get(f, f)
            nf[fn] = self.rewrite(t, f, fn, full); ne[fn] = self.eol.get(f, self.default_eol)
        self.files, self.eol = nf, ne
        return full

    def ensure_import(self, path, target):
        t = self.files[path]
        for m in DIRECTIVE.finditer(t):
            if m.group(2) == "import":
                r, _ = self.resolve(path.parent, m.group(5))
                if r == target: return
        style_pkg = self.uses_package_style(t)
        spec = self.spec_for(target, "package" if style_pkg else "relative", path)
        ends = [m.end() for m in re.finditer(r"^import\s+['\"][^;]*;[ \t]*$", t, re.M)]
        line = "import '%s';" % spec
        if ends: pos = max(ends); self.files[path] = t[:pos] + "\n" + line + t[pos:]
        else: self.files[path] = line + "\n" + t

    def changes(self):
        mod = [p for p in self.files if p in self.orig and self.files[p] != self.orig[p]]
        created = [p for p in self.files if p not in self.orig]
        deleted = [p for p in self.orig if p not in self.files]
        return sorted(mod), sorted(created), sorted(deleted)

    def commit(self):
        mod, created, deleted = self.changes()
        bdir = self.p.root / BACKUP / time.strftime("%Y%m%d_%H%M%S")
        man = {"created": [], "restored": []}
        for p in mod + deleted:
            rel = p.relative_to(self.p.root); dst = bdir / "files" / rel
            dst.parent.mkdir(parents=True, exist_ok=True); shutil.copy2(p, dst); man["restored"].append(posix(rel))
        for p in deleted: p.unlink()
        for p in mod + created:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(self.files[p].replace("\n", self.eol.get(p, self.default_eol)).encode("utf-8"))
            if p in created: man["created"].append(posix(p.relative_to(self.p.root)))
        bdir.mkdir(parents=True, exist_ok=True)
        (bdir / "manifest.json").write_text(json.dumps(man), encoding="utf-8")
        remove_empty_dirs(self.p.lib)
        return len(mod), len(created), len(deleted), bdir.name


def remove_empty_dirs(base):
    for d in sorted([p for p in base.rglob("*") if p.is_dir()], key=lambda x: -len(str(x))):
        try:
            if not any(d.iterdir()): d.rmdir()
        except Exception: pass

def revert(root):
    base = root / BACKUP
    if not base.exists() or not any(base.iterdir()): print("مفيش backup."); return 1
    last = sorted(d for d in base.iterdir() if d.is_dir())[-1]
    man = json.loads((last / "manifest.json").read_text(encoding="utf-8"))
    for rel in man["created"]:
        p = root / rel
        if p.exists(): p.unlink()
    for rel in man["restored"]:
        dst = root / rel; dst.parent.mkdir(parents=True, exist_ok=True); shutil.copy2(last / "files" / rel, dst)
    remove_empty_dirs(root / "lib"); shutil.rmtree(last)
    print("رجّعت %s: %d ملف اترجع، %d ملف جديد اتمسح." % (last.name, len(man["restored"]), len(man["created"])))
    return 0


# ============================== stage: names ==================================
def fix_seg(seg, is_file):
    if seg in ("lib", "test") or seg == "main.dart": return seg
    name, ext = (seg.split(".", 1) if (is_file and "." in seg) else (seg, ""))
    n = name.replace(" ", "_").replace("-", "_").replace("%20", "_")
    if re.search(r"[A-Z]", n): n = snake(n)
    for pat, rep in FILE_TYPOS: n = re.sub(pat, rep, n)
    n = re.sub(r"_+", "_", n)
    return n + ("." + ext if ext else "")

def stage_names(ws):
    root = ws.p.root; moves = {}; taken = set(ws.files)
    for p in sorted(ws.files):
        rel = p.relative_to(root); parts = list(rel.parts)
        newp = [fix_seg(s, i == len(parts) - 1) for i, s in enumerate(parts)]
        if newp != parts:
            tgt = norm(root.joinpath(*newp))
            if tgt in taken and tgt != p: ws.log.append("[SKIP] %s -> %s (الاسم الجديد موجود)" % (posix(rel), posix(tgt.relative_to(root)))); continue
            moves[p] = tgt
    if moves:
        full = ws.apply_moves(moves)
        for o, n in sorted(full.items()):
            if not is_generated(o): ws.log.append("[RENAME] %s -> %s" % (posix(o.relative_to(root)), posix(n.relative_to(root))))
    n = 0
    for f, t in list(ws.files.items()):
        nt = t
        for a, b in IDENT_SUBS: nt = nt.replace(a, b)
        if nt != t: ws.files[f] = nt; n += 1
    ws.log.append("[IDENT] typo identifiers fixed in %d file(s)" % n)


# ============================= stage: structure ===============================
def group_of(name):
    for g, kws in GROUPS:
        if any(k in name for k in kws): return g
    return None

def stage_structure(ws):
    root, lib = ws.p.root, ws.p.lib; moves = {}
    srcs = [p for p in ws.files if not is_generated(p) and str(p).startswith(str(lib))]
    targets = set(ws.files)
    def add(old, new):
        new = norm(new)
        if new == old or new in targets or new in moves.values(): return
        moves[old] = new
    for p in srcs:                                              # presentation/home.dart -> presentation/home/home_view.dart
        if p.parent == lib / "presentation":
            stem = p.stem; feat = re.sub(r"_(view|page|screen)$", "", stem)
            nm = stem if re.search(r"_(view|page|screen)$", stem) else stem + "_view"
            add(p, lib / "presentation" / feat / (nm + ".dart"))
    for d in GROUP_DIRS:
        for p in srcs:
            if posix(p.parent.relative_to(root)) == d:
                g = group_of(p.name)
                if g: add(p, p.parent / g / p.name)
    for d in STEM_FOLDER_DIRS:
        for p in srcs:
            if posix(p.parent.relative_to(root)) == d: add(p, p.parent / p.stem / p.name)
    for g, names in APP_GROUPS.items():
        for p in srcs:
            if p.parent == lib / "app" and (p.name in names or (g == "services" and p.name.endswith("_service.dart"))):
                add(p, lib / "app" / g / p.name)
    if moves:
        full = ws.apply_moves(moves)
        for o, n in sorted(full.items()):
            if not is_generated(o): ws.log.append("[MOVE] %s -> %s" % (posix(o.relative_to(root)), posix(n.relative_to(root))))
    else: ws.log.append("[MOVE] مفيش حاجة تتنقل")


# ================================ stage: text =================================
def stage_text(ws):
    n = 0
    for s in ws.sources():
        edits = []
        for (st, en, content, interp) in s.lits:
            nc = content
            for k, v in AR_TYPOS.items(): nc = nc.replace(k, v)
            if nc != content:
                cs = st + (1 if s.text[st] != "r" else 2)
                if s.text.startswith(s.text[st] * 3, st): cs = st + 3
                edits.append((cs, cs + len(content), nc))
        if edits:
            ws.files[s.path], _ = apply_edits(s.text, edits); n += len(edits)
            ws.log.append("[TEXT] %s: %d typo(s)" % (s.rel, len(edits)))
    ws.log.append("[TEXT] Arabic typos fixed: %d" % n)


# ============================== stage: widgets ================================
def is_ui(s):
    r = s.rel
    return r.startswith("lib/presentation/") and "/resources/" not in r and not r.endswith(("_cubit.dart", "_state.dart"))

TOP_PRIV_RE = re.compile(r"^(?!class\b|abstract\b|import\b|part\b|export\b|@|//)\S[^\n]*?\b(_[A-Za-z]\w*)\s*(?:=|\(|=>|;)", re.M)

def declared_private(s, classes):
    names = {c["name"] for c in classes if c["name"].startswith("_")}
    for m in re.finditer(r"^(?:enum|typedef|mixin|extension)\s+(_\w+)", s.masked, re.M): names.add(m.group(1))
    depth = depth_map(s.masked)
    for m in TOP_PRIV_RE.finditer(s.masked):
        if depth[m.start()] == 0: names.add(m.group(1))
    return names

def stage_widgets(ws):
    root = ws.p.root
    all_pub = set()
    for s in ws.sources():
        for c in parse_classes(s):
            if not c["name"].startswith("_"): all_pub.add(c["name"])
    created = {}
    for s in ws.sources():
        if not is_ui(s): continue
        classes = parse_classes(s)
        if not any(c["name"].startswith("_") and c["extends"] in WIDGET_BASES for c in classes): continue
        declared = declared_private(s, classes)
        units = {}
        for c in classes:
            if c["name"].startswith("_") and c["extends"] in WIDGET_BASES and not re.search(KEEP_IN_VIEW, c["name"]):
                units[c["name"]] = {"w": c, "blocks": [c], "states": set()}
        for c in classes:
            if c["extends"] in STATE_BASES and c["generic"] in units:
                units[c["generic"]]["blocks"].append(c); units[c["generic"]]["states"].add(c["name"])
        for nm, u in units.items():
            refs = set()
            for b in u["blocks"]: refs |= set(re.findall(r"\b_[A-Za-z]\w*\b", s.masked[b["start"]:b["end"]]))
            u["refs"] = (refs & declared) - {nm} - u["states"]
        changed = True
        while changed:
            changed = False
            for nm in list(units):
                bad = [r for r in units[nm]["refs"] if r not in units]
                if bad:
                    ws.log.append("[WIDGET-SKIP] %s: %s يعتمد على %s (مش widget قابل للنقل)" % (s.rel, nm, ", ".join(sorted(bad))))
                    del units[nm]; changed = True
        if not units: continue
        feature = s.rel.split("/")[2] if s.rel.count("/") >= 3 else "common"
        wdir = s.path.parent if s.path.parent.name == "widgets" else s.path.parent / "widgets"
        rename, newfiles = {}, {}
        for nm in sorted(units):
            base = nm[1:]; pub = base
            if pub in all_pub or pub in rename.values(): pub = pascal(feature) + base
            fp = wdir / (snake(pub) + ".dart")
            if fp in ws.files or fp in created:
                ws.log.append("[WIDGET-SKIP] %s: %s الملف %s موجود" % (s.rel, nm, fp.name)); continue
            rename[nm] = pub; newfiles[nm] = fp
        if not rename: continue
        all_pub |= set(rename.values())
        ren_edits_src = []
        for nm, pub in rename.items():
            for m in re.finditer(r"\b" + re.escape(nm) + r"\b", s.masked): ren_edits_src.append((m.start(), m.end(), pub))
        import_stmts = re.findall(r"^import\s+['\"][^;]*;[ \t]*$", s.text, re.M)
        for nm, pub in rename.items():
            u = units[nm]; parts = []
            for b in sorted(u["blocks"], key=lambda b: b["hdr"]):
                # re-slice after rename: compute shift by applying edits restricted to block
                seg_edits = [(a - b["hdr"], z - b["hdr"], r) for (a, z, r) in ren_edits_src if b["hdr"] <= a and z <= b["end"]]
                seg, _ = apply_edits(s.text[b["hdr"]:b["end"]], seg_edits); parts.append(seg.strip("\n"))
            imps = "\n".join(ws.rewrite(x, s.path, newfiles[nm], {}) for x in import_stmts)
            sib = sorted({rename[r] for r in u["refs"] if r in rename})
            extra = "".join("import '%s';\n" % (snake(x) + ".dart") for x in sib)
            ws.files[newfiles[nm]] = imps + "\n" + extra + "\n" + "\n\n".join(parts) + "\n"
            ws.eol[newfiles[nm]] = ws.eol.get(s.path, ws.default_eol); created[newfiles[nm]] = nm
            ws.log.append("[WIDGET] %s: %s -> %s" % (s.rel, nm, posix(newfiles[nm].relative_to(root))))
        removal = []
        for nm in rename:
            for b in units[nm]["blocks"]:
                e = b["end"]
                while e < len(s.text) and s.text[e] == "\n" and e - b["end"] < 2: e += 1
                removal.append((b["hdr"], e, ""))
        new_text, _ = apply_edits(s.text, removal + ren_edits_src)
        ws.files[s.path] = new_text
        remaining_idents = set(re.findall(r"\b[A-Za-z_]\w*\b", scan(new_text)[0]))
        for nm, pub in rename.items():
            if pub in remaining_idents: ws.ensure_import(s.path, newfiles[nm])


# ============================ stage: hardcoded values =========================
AR = re.compile(r"[\u0600-\u06FF]")

def human_text(c):
    c = re.sub(r"\$\{[^}]*\}|\$\w+", "", c).strip()
    if not c: return False
    if AR.search(c): return True
    if re.match(r"^(package:|dart:|assets/|/|https?:|[\w./-]+\.(png|svg|json|jpg|jpeg|webp|ttf|mp3|wav))", c): return False
    return bool(re.search(r"[A-Za-z]{2,}\s+[A-Za-z]{2,}", c))

SKIP_LINE = re.compile(r"^(import|export|part)\b|^@|debugPrint\(|\bprint\(|\blog\(|DateFormat|NumberFormat|RegExp|Uri\.|jsonDecode|assert\(|Logger|AppLogger")

def fmtnum(sv):
    f = float(sv)
    return str(int(f)) if f.is_integer() else sv.rstrip("0").replace(".", "_")

def num_decl(cls, prefix, sv): return "static const double %s%s = %s;" % (prefix, fmtnum(sv), repr(float(sv)))

def enclosing_call(m, pos):
    d = 0; i = pos - 1; lim = max(0, pos - 800)
    while i >= lim:
        ch = m[i]
        if ch == ")": d += 1
        elif ch == "(":
            if d == 0:
                mm = re.search(r"([\w.]+)\s*$", m[:i]); return (mm.group(1), mm.start(1)) if mm else (None, i)
            d -= 1
        elif ch == ";" and d == 0: return None, None
        i -= 1
    return None, None

def padding_or_margin(m, call_start):
    k = re.search(r"\b(\w+)\s*:\s*(?:const\s+)?$", m[:call_start])
    return "Margin" if k and k.group(1) == "margin" else "Padding"

class ResourceBook:
    """reads existing constants from resources/ and collects additions."""
    def __init__(self, ws):
        self.ws = ws; self.files = {}
        for p in ws.files:
            if "/presentation/resources/" in posix(p) and not is_generated(p): self.files[p] = ws.files[p]
        self.cls_file = {}; self.members = defaultdict(dict); self.hex = {}; self.strings = {}; self.taken = set()
        self.add = defaultdict(list); self.need_imports = defaultdict(set)
        for p, t in self.files.items():
            m, _ = scan(t)
            for cm in re.finditer(r"\bclass\s+(\w+)[^{;]*\{", m):
                self.cls_file[cm.group(1)] = p
                end = match_pair(m, cm.end() - 1, "{", "}"); body = t[cm.end():end]
                for mm in re.finditer(r"static\s+const\s+double\s+(\w+)\s*=\s*([\d.]+)\s*;", body):
                    self.members[cm.group(1)][round(float(mm.group(2)), 4)] = mm.group(1)
                for mm in re.finditer(r"static\s+const\s+Color\s+(\w+)\s*=\s*(?:Color\(\s*0x([0-9A-Fa-f]{8})\s*\)|(Colors\.\w+))", body):
                    if mm.group(2): self.hex.setdefault(mm.group(2).upper(), mm.group(1))
                    else: self.hex.setdefault("C:" + mm.group(3), mm.group(1))
                for mm in re.finditer(r"static\s+const\s+String\s+(\w+)\s*=\s*(['\"])(.*?)\2\s*;", body, re.S):
                    self.strings.setdefault(mm.group(3), mm.group(1))
            self.taken |= set(re.findall(r"\b\w+\b", t))

    def number(self, kind, sv):
        cls, pre = NUM_CLASSES[kind]
        if cls not in self.cls_file: return None
        v = round(float(sv), 4); name = self.members[cls].get(v)
        if not name:
            name = pre + fmtnum(sv); self.members[cls][v] = name
            self.add[cls].append(num_decl(cls, pre, sv)); self.taken.add(name)
        self.need_imports[cls_file_key(self, cls)].add(cls)
        return "%s.%s" % (cls, name)

    def duration(self, ms):
        cls = "AppDuration"
        if cls not in self.cls_file: return None
        # existing consts: parse text
        t = self.files[self.cls_file[cls]]
        for mm in re.finditer(r"static\s+const\s+Duration\s+(\w+)\s*=\s*Duration\(\s*(milliseconds|seconds)\s*:\s*(\d+)\s*\)", t):
            if int(mm.group(3)) * (1000 if mm.group(2) == "seconds" else 1) == ms: return "AppDuration." + mm.group(1)
        name = "d%d" % ms
        decl = "static const Duration %s = Duration(milliseconds: %d);" % (name, ms)
        if decl not in self.add[cls] and name not in self.taken:
            self.add[cls].append(decl); self.taken.add(name)
        self.need_imports[cls_file_key(self, cls)].add(cls)
        return "AppDuration." + name

    def color(self, hexv=None, cname=None):
        cls = "ColorManager"
        if cls not in self.cls_file: return None
        if hexv:
            key = hexv.upper(); name = self.hex.get(key)
            if not name:
                name = "c" + key; self.hex[key] = name
                self.add[cls].append("static const Color %s = Color(0x%s);" % (name, key)); self.taken.add(name)
        else:
            name = self.hex.get("C:Colors." + cname)
            if not name and cname in COLORS_VALUES: name = self.hex.get(COLORS_VALUES[cname])
            if not name:
                name = cname if cname not in self.taken else "colors" + cname.capitalize()
                self.hex["C:Colors." + cname] = name
                self.add[cls].append("static const Color %s = Colors.%s;" % (name, cname)); self.taken.add(name)
        self.need_imports[cls_file_key(self, cls)].add(cls)
        return "ColorManager." + name

    def string(self, s, content, interp_info, counter):
        cls = "AppStrings"
        if cls not in self.cls_file: return None
        if interp_info is None:
            name = self.strings.get(content)
            if not name:
                base = camel(s.path.stem); n = counter[s.rel]
                while True:
                    n += 1; name = "%sText%d" % (base, n)
                    if name not in self.taken: break
                counter[s.rel] = n; self.strings[content] = name; self.taken.add(name)
                self.add[cls].append("static const String %s = '%s';" % (name, content))
            self.need_imports[cls_file_key(self, cls)].add(cls)
            return "AppStrings.%s" % name
        template, params, args = interp_info
        key = "F:" + template + "|" + ",".join(params)
        name = self.strings.get(key)
        if not name:
            base = camel(s.path.stem); n = counter[s.rel]
            while True:
                n += 1; name = "%sText%d" % (base, n)
                if name not in self.taken: break
            counter[s.rel] = n; self.strings[key] = name; self.taken.add(name)
            self.add[cls].append("static String %s(%s) =>\n      '%s';" % (name, ", ".join("Object? " + p for p in params), template))
        self.need_imports[cls_file_key(self, cls)].add(cls)
        return "AppStrings.%s(%s)" % (name, ", ".join(args))

    def flush(self):
        """write additions into the resource classes (inside ws.files)."""
        bypath = defaultdict(list)
        for cls, lines in self.add.items():
            if lines: bypath[self.cls_file[cls]].append((cls, lines))
        for p, items in bypath.items():
            t = self.ws.files[p]; m, _ = scan(t); inserts = []
            for cls, lines in items:
                cm = re.search(r"\bclass\s+" + cls + r"\b[^{;]*\{", m)
                end = match_pair(m, cm.end() - 1, "{", "}")
                block = "\n  // ── auto-extracted by mizan_refactor ──\n" + "\n".join("  " + l for l in lines) + "\n"
                inserts.append((end, end, block))
            self.ws.files[p], _ = apply_edits(t, inserts)

def cls_file_key(book, cls): return book.cls_file[cls]

def interp_parse(content, text_quote):
    """returns (template, params, args) or None if it cannot be converted safely."""
    params, args, pmap = [], [], {}
    def take(arg):
        if arg in pmap: return pmap[arg]
        if re.fullmatch(r"[A-Za-z_]\w*(?:[.?!]+\w+)*", arg):
            nm = re.split(r"[.?!]+", arg)[-1]
        else: nm = "p%d" % (len(params) + 1)
        if nm in RESERVED or nm in params or not re.match(r"[A-Za-z_]", nm): nm = "p%d" % (len(params) + 1)
        pmap[arg] = nm; params.append(nm); args.append(arg); return nm
    out, i, n = [], 0, len(content)
    while i < n:
        c = content[i]
        if c == "\\": out.append(content[i:i + 2]); i += 2; continue
        if c == "$":
            if i + 1 < n and content[i + 1] == "{":
                d, j = 1, i + 2
                while j < n and d:
                    d += {"{": 1, "}": -1}.get(content[j], 0); j += 1
                expr = content[i + 2:j - 1].strip()
                if not expr or "'" in expr or '"' in expr or "{" in expr or "\n" in expr: return None
                out.append("${%s}" % take(expr)); i = j; continue
            mm = re.match(r"\$([A-Za-z_]\w*)", content[i:])
            if mm: out.append("${%s}" % take(mm.group(1))); i += len(mm.group(0)); continue
        out.append(c); i += 1
    return "".join(out), params, args

def stage_hardcoded(ws):
    book = ResourceBook(ws); counter = defaultdict(int); stats = defaultdict(int); report = []
    for s in ws.sources():
        r = s.rel
        if not r.startswith("lib/presentation/") or "/resources/" in r: continue
        ui = is_ui(s); edits = []; m = s.masked
        # ---------- strings ----------
        for (st, en, content, interp) in s.lits:
            if not human_text(content): continue
            lt = s.line_text(st)
            if SKIP_LINE.search(lt): continue
            raw = s.text[st] == "r" and st + 1 < len(s.text) and s.text[st + 1] in "'\""
            triple = s.text.startswith(s.text[st] * 3, st)
            if raw or triple: report.append((r, s.line(st), "STRING(raw/triple)", content[:40])); continue
            prev = m[:st].rstrip()[-1:]; nxt = m[en:].lstrip()[:1]
            if prev in "'\"" and prev or nxt in "'\"" and nxt:
                report.append((r, s.line(st), "STRING(adjacent literals)", content[:40])); continue
            if s.text[st] != "'" and "'" in content: report.append((r, s.line(st), "STRING(quote)", content[:40])); continue
            info = None
            if interp:
                info = interp_parse(content, s.text[st])
                if info is None: report.append((r, s.line(st), "STRING(complex interpolation)", content[:40])); continue
            elif "$" in content.replace("\\$", ""): report.append((r, s.line(st), "STRING($)", content[:40])); continue
            rep = book.string(s, content, info, counter)
            if rep: edits.append((st, en, rep)); stats["strings"] += 1
        if ui:
            # ---------- colors ----------
            for mm in re.finditer(r"(?:\bconst\s+)?\bColor\(\s*0x([0-9A-Fa-f]{8})\s*\)", m):
                rep = book.color(hexv=mm.group(1))
                if rep: edits.append((mm.start(), mm.end(), rep)); stats["colors"] += 1
            for mm in re.finditer(r"\bColors\.([a-z]\w*)(?![\w\[])", m):
                if m[mm.end():mm.end() + 6].startswith(".shade"): report.append((r, s.line(mm.start()), "COLOR(shade)", mm.group(0))); continue
                rep = book.color(cname=mm.group(1))
                if rep: edits.append((mm.start(), mm.end(), rep)); stats["colors"] += 1
            for mm in re.finditer(r"\bColor\.from(?:ARGB|RGBO)\([^)]*\)|\bColors\.\w+(?:\[\d+\]|\.shade\d+)", m):
                report.append((r, s.line(mm.start()), "COLOR(non-const/shade)", mm.group(0)))
            # ---------- numbers ----------
            for mm in re.finditer(r"(?<![\w.$])(\d+(?:\.\d+)?)\.(w|h|r|sp)\b", m):
                num, unit = mm.group(1), mm.group(2)
                if float(num) == 0: continue
                if unit == "sp": kind = "Font"
                else:
                    callee, cs = enclosing_call(m, mm.start()); kind = "Size"
                    if callee and re.search(r"EdgeInsets(?:Directional)?\.\w+$", callee): kind = padding_or_margin(m, cs)
                    elif callee and re.search(r"(?:Radius|BorderRadius)\.(?:circular|all|elliptical)$", callee): kind = "Radius"
                    elif callee and callee.endswith("BoxShadow") and False: kind = "Size"
                    elif unit == "r" and re.search(r"\b(?:radius|borderRadius)\s*:\s*$", m[max(0, mm.start() - 30):mm.start()]): kind = "Radius"
                rep = book.number(kind, num)
                if rep: edits.append((mm.start(1), mm.end(1), rep)); stats["numbers"] += 1
            for mm in re.finditer(r"\b(%s)\s*:\s*(\d+(?:\.\d+)?)(?![\w.])" % "|".join(NAMED_NUM), m):
                if float(mm.group(2)) == 0: continue
                if mm.group(1) == "height":
                    callee, _c = enclosing_call(m, mm.start())
                    if callee and re.search(r"(TextStyle|copyWith)$", callee): continue
                rep = book.number(NAMED_NUM[mm.group(1)], mm.group(2))
                if rep: edits.append((mm.start(2), mm.end(2), rep)); stats["numbers"] += 1
            for mm in re.finditer(r"\b(?:EdgeInsets(?:Directional)?\.(?:all|only|symmetric|fromLTRB)|(?:BorderRadius|Radius)\.circular)\s*\(", m):
                po = mm.end() - 1; pc = match_pair(m, po, "(", ")"); body = m[po + 1:pc]
                kind = "Radius" if "ircular" in mm.group(0) else padding_or_margin(m, mm.start())
                dep = 0
                for nm in re.finditer(r"[()]|(?<![\w.$])\d+(?:\.\d+)?(?![\w]|\.\w)", body):
                    tok = nm.group(0)
                    if tok == "(": dep += 1
                    elif tok == ")": dep -= 1
                    elif dep == 0 and float(tok) != 0:
                        rep = book.number(kind, tok)
                        if rep: edits.append((po + 1 + nm.start(), po + 1 + nm.end(), rep)); stats["numbers"] += 1
            for mm in re.finditer(r"(?:\bconst\s+)?\bDuration\(\s*(milliseconds|seconds)\s*:\s*(\d+)\s*\)", m):
                ms = int(mm.group(2)) * (1000 if mm.group(1) == "seconds" else 1)
                rep = book.duration(ms)
                if rep: edits.append((mm.start(), mm.end(), rep)); stats["durations"] += 1
        if edits:
            new, done = apply_edits(s.text, edits); ws.files[s.path] = new
    book.flush()
    # imports
    for s in ws.sources():
        if not s.rel.startswith("lib/presentation/") or "/resources/" in s.rel: continue
        mk = s.masked
        for cls, p in book.cls_file.items():
            if re.search(r"\b" + cls + r"\.", mk): ws.ensure_import(s.path, p)
    ws.log.append("[HARDCODED] replaced: strings=%d colors=%d numbers=%d durations=%d" % (stats["strings"], stats["colors"], stats["numbers"], stats["durations"]))
    ws.log.append("[HARDCODED] new constants added to resources: %d" % sum(len(v) for v in book.add.values()))
    ws.skipped_hardcoded = report
    if report:
        by = defaultdict(int)
        for _, _, k, _ in report: by[k] += 1
        ws.log.append("[HARDCODED] left for manual review: " + ", ".join("%s=%d" % kv for kv in sorted(by.items())))


# ================================== verify ====================================
def verify(ws):
    problems = []; root = ws.p.root
    declared = defaultdict(set)
    for p, t in ws.files.items():
        m, _ = scan(t)
        rel = posix(p.relative_to(root))
        if m.count("{") != m.count("}") or m.count("(") != m.count(")") or m.count("[") != m.count("]"):
            problems.append("%s: brackets غير متوازنة" % rel)
        for d in DIRECTIVE.finditer(t):
            tgt, _ = ws.resolve(p.parent, d.group(5))
            if tgt is not None and tgt not in ws.files and not (tgt.exists() and tgt.suffix != ".dart"):
                if not (is_generated(tgt) or d.group(2).startswith("part")) :
                    problems.append("%s: import مش لاقي %s" % (rel, d.group(5)))
                elif d.group(2) == "part" and not is_generated(tgt):
                    problems.append("%s: part مش لاقي %s" % (rel, d.group(5)))
        for mm in re.finditer(r"^(?:abstract\s+|final\s+|base\s+|sealed\s+|mixin\s+)*(?:class|enum|typedef|mixin|extension)\s+(\w+)", m, re.M):
            declared[p].add(mm.group(1))
        if not is_generated(p) and not re.search(r"part\s+'[^']*\.(freezed|g)\.dart'", t):
            for nm in set(re.findall(r"\b_[A-Z]\w*\b", m)):
                if not re.search(r"\b(class|enum|typedef|mixin|extension)\s+" + nm + r"\b", m) and not re.search(r"\b" + nm + r"\s*=", m):
                    problems.append("%s: بيستخدم %s بس مش معرّف في الملف" % (rel, nm))
    names = defaultdict(list)
    for p, ns in declared.items():
        if is_generated(p): continue
        for n in ns:
            if not n.startswith("_"): names[n].append(posix(p.relative_to(root)))
    for n, fs in names.items():
        if len(fs) > 1: problems.append("class %s معرّف مرتين: %s" % (n, ", ".join(sorted(fs))))
    return problems


# =================================== audit ====================================
LOGIC_RES = [("setState", r"\bsetState\s*\("), ("async/await", r"\b(?:async|await)\b"),
             ("getIt", r"\bgetIt\s*[<(]"), ("DateTime.now", r"\bDateTime\.now\(\)"),
             ("data-transform", r"\.(?:where|fold|reduce|firstWhere|sort|split|substring|padLeft|toStringAsFixed|replaceAll)\s*\(|\b(?:int|double|num|DateTime)\.(?:parse|tryParse)\("),
             ("switch", r"\bswitch\s*\(")]
LOGIC_METHOD = re.compile(r"^[ \t]+(?:static\s+)?(?:String|int|double|bool|num|DateTime|Color|List<[^>\n]*>|Map<[^>\n]*>)\??[ \t]+(?:get[ \t]+)?\w+[ \t]*(?:\(|=>)", re.M)

def audit(ws, out_dir):
    root = ws.p.root; F = []
    def add(rule, s, pos, msg, sug=""):
        F.append(dict(rule=rule, file=s.rel, line=s.line(pos) if pos is not None else 0, msg=msg, suggest=sug))
    for s in ws.sources():
        r = s.rel; ui = is_ui(s)
        if "/resources/" in r: continue
        for (st, en, content, interp) in s.lits:
            if human_text(content) and r.startswith("lib/") and not SKIP_LINE.search(s.line_text(st)):
                add("HARDCODED_STRING", s, st, content[:50])
        if r.startswith("lib/presentation/"):
            for mm in re.finditer(r"\bColor\(\s*0x|\bColors\.\w+", s.masked): add("HARDCODED_COLOR", s, mm.start(), mm.group(0))
            for mm in re.finditer(r"(?<![\w.$])\d+(?:\.\d+)?\.(?:w|h|r|sp)\b", s.masked): add("MAGIC_NUMBER", s, mm.start(), mm.group(0))
        if ui:
            for rule, rx in LOGIC_RES:
                for mm in re.finditer(rx, s.masked): add("VIEW_LOGIC:" + rule, s, mm.start(), mm.group(0), "move to cubit/state")
            for mm in LOGIC_METHOD.finditer(s.masked): add("VIEW_LOGIC:helper-method", s, mm.start(), mm.group(0).strip(), "move to cubit/state getter/mapper")
            for key in ("BlocBuilder", "BlocConsumer"):
                for mm in re.finditer(r"\b" + key + r"\s*<", s.masked):
                    k = mm.end(); d = 1
                    while k < len(s.masked) and d: d += {"<": 1, ">": -1}.get(s.masked[k], 0); k += 1
                    po = s.masked.find("(", k)
                    if po >= 0 and "buildWhen" not in s.masked[po:match_pair(s.masked, po, "(", ")")]:
                        add("BLOC_NO_BUILDWHEN", s, mm.start(), key + " بدون buildWhen", "buildWhen أو BlocSelector")
            if len(s.text.split("\n")) > 300 and "/widgets/" not in r: add("LONG_VIEW_FILE", s, 0, "%d سطر" % len(s.text.split("\n")), "قسّمه widgets")
        if r.endswith("_cubit.dart"):
            for mm in re.finditer(r"^  (?!static|final|const|late|@|return)(?:[A-Z]\w*(?:<[^;=]*>)?\??|int|double|bool|String|num)[ \t]+([a-z]\w*)[ \t]*(?:=[^;]*)?;", s.masked, re.M):
                add("CUBIT_MUTABLE_FIELD", s, mm.start(), mm.group(0).strip(), "move into State")
            if re.search(r"\b(Timer|StreamSubscription)\b", s.masked):
                cl = re.search(r"Future<void>\s+close\s*\(\s*\)\s*(?:async\s*)?\{", s.masked)
                body = s.masked[cl.end():match_pair(s.masked, cl.end() - 1, "{", "}")] if cl else ""
                if "cancel()" not in body: add("CUBIT_NO_CANCEL", s, 0, "Timer/Subscription بدون cancel في close()")
            for mm in re.finditer(r"@lazySingleton\s+class\s+(\w+Cubit)", s.masked):
                if mm.group(1) not in ALLOWED_SINGLETON_CUBITS: add("CUBIT_LAZY_SINGLETON", s, mm.start(), mm.group(1), "@injectable")
            for mm in re.finditer(r"^  (?:static\s+)?(?:Future(?:<[^\n{;]*>)?|void)\s+(\w+)\s*\(", s.masked, re.M):
                po = mm.end() - 1; pc = match_pair(s.masked, po, "(", ")"); j = pc + 1
                while j < len(s.masked) and s.masked[j] in " \t\n": j += 1
                if s.masked.startswith("async", j):
                    j += 5
                    while j < len(s.masked) and s.masked[j] in " \t\n": j += 1
                if j < len(s.masked) and s.masked[j] == "{":
                    body = s.masked[j:match_pair(s.masked, j, "{", "}")]; ai = body.find("await")
                    if ai >= 0 and "emit(" in body[ai:] and "isClosed" not in body[ai:]:
                        add("CUBIT_EMIT_AFTER_AWAIT", s, mm.start(), mm.group(1) + "(): emit بعد await بدون isClosed", "if (isClosed) return;")
    by_rule = defaultdict(int)
    for f in F: by_rule[f["rule"]] += 1
    by_file = defaultdict(list)
    for f in F: by_file[f["file"]].append(f)
    md = ["# Mizan audit", "", "Total: %d" % len(F), "", "## Summary", ""] + ["- `%s`: %d" % kv for kv in sorted(by_rule.items(), key=lambda x: -x[1])] + [""]
    for fn, items in sorted(by_file.items(), key=lambda x: -len(x[1])):
        md.append("### %s (%d)" % (fn, len(items)))
        for f in sorted(items, key=lambda f: f["line"]):
            md.append("- L%d `[%s]` %s%s" % (f["line"], f["rule"], f["msg"], (" -> " + f["suggest"]) if f["suggest"] else ""))
        md.append("")
    (out_dir / "refactor_report.md").write_text("\n".join(md), encoding="utf-8")
    # agent-ready tasks: only things a script can NOT do (logic -> cubit)
    tasks = ["# مهام نقل الـ logic من الـ View للـ Cubit (للـ agent)", "",
             "قواعد: ملف واحد في المرة. لا تغيّر أي سلوك. بعد كل ملف شغّل `flutter analyze`. ممنوع string/لون/رقم hardcoded (استخدم AppStrings/ColorManager/AppSize...).", ""]
    n = 0
    for fn, items in sorted(by_file.items()):
        lg = [f for f in items if f["rule"].startswith("VIEW_LOGIC") or f["rule"] in ("BLOC_NO_BUILDWHEN", "LONG_VIEW_FILE")]
        if not lg: continue
        n += 1; tasks.append("## %d) `%s`" % (n, fn))
        for f in sorted(lg, key=lambda f: f["line"]): tasks.append("- L%d: %s — %s" % (f["line"], f["rule"], f["msg"]))
        tasks += ["- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.", ""]
    (out_dir / "logic_tasks.md").write_text("\n".join(tasks), encoding="utf-8")
    print("\n=== Audit: %d finding ===" % len(F))
    for r_, c in sorted(by_rule.items(), key=lambda x: -x[1]): print("  %-30s %d" % (r_, c))
    print("\nالتقرير: refactor_report.md  |  مهام الـ logic: logic_tasks.md (%d ملف)" % n)
    return F


# =================================== main =====================================
STAGES = [("names", stage_names), ("structure", stage_structure), ("widgets", stage_widgets),
          ("text", stage_text), ("hardcoded", stage_hardcoded)]

def main():
    ap = argparse.ArgumentParser(description="Mizan project refactor tool")
    ap.add_argument("cmd", choices=["all", "names", "structure", "widgets", "text", "hardcoded", "audit", "verify", "revert"])
    ap.add_argument("--apply", action="store_true", help="اكتب فعلاً (من غيرها dry-run)")
    ap.add_argument("--root", default=".")
    a = ap.parse_args()
    root = Path(a.root).resolve()
    if not (root / "pubspec.yaml").exists(): print("شغّل السكربت من فولدر المشروع (جنب pubspec.yaml)."); return 2
    if a.cmd == "revert": return revert(root)
    ws = Workspace(Project(root))
    if a.cmd == "audit": audit(ws, root); return 0
    if a.cmd == "verify":
        pr = verify(ws); print("\n".join(pr) if pr else "verify: كله سليم ✔"); return 1 if pr else 0
    todo = (STAGES + [STAGES[-1]]) if a.cmd == "all" else [x for x in STAGES if x[0] == a.cmd]   # hardcoded twice: nested strings
    for name, fn in todo: fn(ws)
    for l in ws.log: print(l)
    mod, cre, dele = ws.changes()
    print("\nملخص: %d ملف اتعدّل، %d اتعمل، %d اتمسح/اتنقل" % (len(mod), len(cre), len(dele)))
    allp = verify(ws)
    pr = [x for x in allp if "brackets" in x or "import مش لاقي" in x or "part مش لاقي" in x]
    notes = [x for x in allp if x not in pr]
    if notes:
        print("\nملاحظات (موجودة في مشروعك من قبل، مش بتمنع التنفيذ):"); print("\n".join("  - " + x for x in notes[:20]))
    if pr:
        print("\n⚠ verify لقى مشاكل (%d):" % len(pr)); print("\n".join("  - " + x for x in pr[:40]))
    if not a.apply:
        print("\nDry-run: ولا ملف اتكتب. أضف --apply للتنفيذ."); return 0
    if pr: print("\nوقفت: ما كتبتش حاجة بسبب مشاكل verify. ابعتهالي."); return 1
    mod_, cre_, del_, stamp = ws.commit()
    print("\n✔ اتكتب. backup: %s/%s" % (BACKUP, stamp))
    audit(Workspace(Project(root)), root)
    print("\nالخطوات الجاية:\n  dart run build_runner build --delete-conflicting-outputs\n  dart fix --apply\n  flutter analyze\nولو حصلت مشكلة:  python mizan_refactor.py revert")
    return 0

if __name__ == "__main__":
    sys.exit(main())
