# Runs a Lua test file with lupa (pip install lupa). From the repo root:
#   python tests/run.py tests/test_staging.lua
#   python tests/run.py tests/test_engine.lua <path to Windower's addons/libs folder>
#
# Windower's Lua accepts two things plain Lua 5.1 doesn't: calling a method on a string literal
# ('%d':format(5)) and calling a function right where it's written (function() ... end()).
# For the engine test, this script makes a plain-Lua copy of Windower's libs with those wrapped
# in parentheses, which means the same thing.
import os
import re
import sys
import tempfile

try:
    from lupa import lua51 as L
except ImportError:
    import lupa as L

TOKEN = re.compile(r"""
    (?P<comment>--\[(?P<ceq>=*)\[.*?\](?P=ceq)\]|--[^\n]*)
  | (?P<long>\[(?P<leq>=*)\[.*?\](?P=leq)\])
  | (?P<str>"(?:[^"\\\n]|\\.)*"|'(?:[^'\\\n]|\\.)*')
  | (?P<name>[A-Za-z_][A-Za-z0-9_]*)
  | (?P<num>0[xX][0-9a-fA-F]+|\d+\.?\d*(?:[eE][+-]?\d+)?)
  | (?P<ws>\s+)
  | (?P<op>\.\.\.|\.\.|==|~=|<=|>=|.)
""", re.S | re.X)

OPEN = {'function', 'if', 'do', 'repeat'}
CLOSE = {'end', 'until'}


def to_plain_lua(src):
    toks = []
    for m in TOKEN.finditer(src):
        kind = next(k for k in ('comment', 'long', 'str', 'name', 'num', 'ws', 'op') if m.group(k) is not None)
        toks.append([kind, m.group(0)])

    def next_sig(i):
        j = i + 1
        while j < len(toks) and toks[j][0] in ('ws', 'comment'):
            j += 1
        return j

    def prev_sig(i):
        j = i - 1
        while j >= 0 and toks[j][0] in ('ws', 'comment'):
            j -= 1
        return j

    # string literal followed by ':' -> wrap in parens
    for i, (kind, text) in enumerate(toks):
        if kind in ('str', 'num') or (kind == 'name' and text in ('true', 'false', 'nil')):
            j = next_sig(i)
            if j < len(toks) and toks[j][1] == ':':
                toks[i][1] = '(' + text + ')'

    # anonymous function expression whose 'end' is followed by ( : [ . -> wrap in parens
    for i, (kind, text) in enumerate(toks):
        if kind == 'name' and text == 'function':
            j = next_sig(i)
            if j < len(toks) and toks[j][0] == 'name':
                continue  # a named function statement
            depth, k = 0, i
            while k < len(toks):
                if toks[k][0] == 'name':
                    if toks[k][1] in OPEN:
                        depth += 1
                    elif toks[k][1] in CLOSE:
                        depth -= 1
                        if depth == 0:
                            break
                k += 1
            n = next_sig(k)
            if n < len(toks) and toks[n][1] in ('(', ':', '[', '.') and toks[n][0] == 'op':
                toks[i][1] = '(' + toks[i][1]
                toks[k][1] = toks[k][1] + ')'
    return ''.join(t[1] for t in toks)


def plain_libs(src_dir):
    out = os.path.join(tempfile.gettempdir(), 'windower_libs_plain')
    for root, _, files in os.walk(src_dir):
        for f in files:
            if f.endswith('.xml'):
                os.makedirs(os.path.join(out, os.path.relpath(root, src_dir)), exist_ok=True)
                with open(os.path.join(root, f), 'rb') as a, open(os.path.join(out, os.path.relpath(root, src_dir), f), 'wb') as b:
                    b.write(a.read())
                continue
            if not f.endswith('.lua'):
                continue
            rel = os.path.relpath(os.path.join(root, f), src_dir)
            dst = os.path.join(out, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            with open(os.path.join(root, f), encoding='utf-8', errors='replace') as fh:
                s = fh.read()
            with open(dst, 'w', encoding='utf-8') as fh:
                fh.write(to_plain_lua(s))
    return out


args = sys.argv[2:]
if args and os.path.isdir(args[0]):
    args[0] = plain_libs(args[0])

rt = L.LuaRuntime(unpack_returned_tuples=True)
rt.globals().ARGS = rt.table(*args)
rt.execute("package.path = './?.lua;' .. package.path")
rt.execute(open(sys.argv[1]).read())
