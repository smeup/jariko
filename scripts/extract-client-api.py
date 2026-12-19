#!/usr/bin/env python3
"""
Lists the jariko API used by compiled client classes: every class, method, constructor and field of
com.smeup.rpgparser referenced by their bytecode, and every jariko interface or class they implement or extend.

Usage: scripts/extract-client-api.py <client-name> <classes-dir>... > contract file section
       Run it on the classes built by scripts/check-clients.sh (target/classes and target/test-classes of each module).
The output is read by ClientApiContractTest. Lines:
  class <name>
  method <owner> <name> <descriptor>
  field <owner> <name>
  implements <jariko type> <implemented methods: name+descriptor, comma separated>
Each line ends with "  # <client-name>".
"""
import os
import re
import subprocess
import sys

PREFIX = "com/smeup/rpgparser/"
ref_re = re.compile(r"// (Method|InterfaceMethod|Field|class) (com/smeup/rpgparser/[^.:\s]+)(?:\.(\"?[^:\"]+\"?):(\S+))?")


def javap(files):
    out = []
    for i in range(0, len(files), 200):
        out.append(subprocess.run(["javap", "-c", "-p"] + files[i:i + 200], capture_output=True, text=True).stdout)
    return "\n".join(out)


def headers(files):
    # -s gives the descriptor of every member declared by the client class
    out = []
    for i in range(0, len(files), 200):
        out.append(subprocess.run(["javap", "-p", "-s"] + files[i:i + 200], capture_output=True, text=True).stdout)
    return "\n".join(out)


def main():
    client, dirs = sys.argv[1], sys.argv[2:]
    files = [os.path.join(r, f) for d in dirs for r, _, fs in os.walk(d) for f in fs if f.endswith(".class")]
    lines = set()
    for kind, owner, name, desc in ref_re.findall(javap(files)):
        owner = owner.replace("/", ".")
        if kind == "class":
            lines.add(f"class {owner.lstrip('[L').rstrip(';')}")
        elif kind == "Field":
            lines.add(f"field {owner} {name}")
        else:
            lines.add(f"method {owner} {name.strip(chr(34))} {desc}")
    # Client classes extending or implementing jariko types, with the methods they declare
    current, declared, supers = None, [], []

    def flush():
        for s in supers:
            lines.add(f"implements {s} {','.join(sorted(set(declared)))}")

    text = headers(files).split("\n")
    i = 0
    while i < len(text):
        line = text[i]
        m = re.match(r"^(?:public |final |abstract |interface |class |enum |private |protected |static )*(?:class|interface|enum) (\S+)(?: extends ([^{]+?))?(?: implements ([^{]+?))? \{", line)
        if m and not line.startswith(" "):
            flush()
            current, declared = m.group(1), []
            names = []
            for grp in (m.group(2), m.group(3)):
                if grp:
                    names += [n.strip().split("<")[0] for n in re.split(r",(?![^<]*>)", grp)]
            supers = [n for n in names if n.startswith("com.smeup.rpgparser.")]
        elif line.startswith("  ") and "(" in line and i + 1 < len(text) and "descriptor:" in text[i + 1]:
            name = line.split("(")[0].split()[-1].split(".")[-1]
            declared.append(name + text[i + 1].split("descriptor:")[1].strip())
        i += 1
    flush()
    for line in sorted(lines):
        print(f"{line}  # {client}")


main()
