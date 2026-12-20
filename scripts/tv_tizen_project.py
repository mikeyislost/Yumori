#!/usr/bin/env python3
"""Fills in the Tizen project `flutter-tizen create` made (CI only).

Usage: tv_tizen_project.py <app id> <title> <version> <icon> [native .so ...]

- tizen-manifest.xml: our package/app id, name, version, TV profile,
  API 6.0 (Samsung TVs from 2021 on), network privileges.
- Runner.csproj: the TV's own native libraries (Isar, rhttp) go into the
  package's lib folder, next to the Flutter engine.
- The launcher icon.
"""
import os
import re
import shutil
import sys

app_id, title, version, icon = sys.argv[1:5]
libs = sys.argv[5:]

man = "tizen/tizen-manifest.xml"
s = open(man, encoding="utf-8-sig").read()
s = re.sub(r'package="[^"]+"', 'package="%s"' % app_id, s, count=1)
s = re.sub(r'appid="[^"]+"', 'appid="%s"' % app_id, s, count=1)
s = re.sub(r'(<manifest[^>]*?)version="[^"]+"', r'\g<1>version="%s"' % version, s, count=1)
s = re.sub(r'api-version="[^"]+"', 'api-version="6.0"', s, count=1)
s = re.sub(r'<profile name="[^"]+"\s*/>', '<profile name="tv"/>', s)
s = re.sub(r"<label>[^<]*</label>", "<label>%s</label>" % title, s)
privs = ["internet", "network.get", "mediastorage", "externalstorage", "display"]
block = "    <privileges>\n%s\n    </privileges>\n" % "\n".join(
    "        <privilege>http://tizen.org/privilege/%s</privilege>" % p for p in privs)
if "<privileges>" not in s:
    s = s.replace("</manifest>", block + "</manifest>")
open(man, "w", encoding="utf-8").write(s)
print(s)

proj = "tizen/Runner.csproj"
c = open(proj, encoding="utf-8-sig").read()
if libs:
    items = "\n".join('    <TizenTpkUserIncludeFiles Include="%s">\n      <TizenTpkSubDir>lib/</TizenTpkSubDir>\n    </TizenTpkUserIncludeFiles>'
                      % os.path.abspath(l) for l in libs)
    c = c.replace("</Project>", "  <ItemGroup>\n%s\n  </ItemGroup>\n\n</Project>" % items)
open(proj, "w", encoding="utf-8").write(c)
print(c)

for d in ("tizen/shared/res",):
    os.makedirs(d, exist_ok=True)
    shutil.copy(icon, os.path.join(d, "ic_launcher.png"))
