import pathlib, re, sys
root = pathlib.Path(__file__).parent / "skills"
ok = True
for d in sorted(root.iterdir()):
    f = d / "SKILL.md"
    if not f.exists(): print("MISSING", f); ok=False; continue
    t = f.read_text()
    m = re.match(r"---\nname: (.+)\ndescription: (.+)\n---", t)
    if not m or m.group(1).strip() != d.name: print("BAD FRONTMATTER", d.name); ok=False
    if len(t) < 800: print("TOO SHORT", d.name); ok=False
    print("OK", d.name, len(t.split()), "words")
sys.exit(0 if ok else 1)
