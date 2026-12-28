#!/bin/sh
# Runs every check. GODOT can point at another binary.
cd "$(dirname "$0")/.." || exit 1
G="${GODOT:-godot4}"
"$G" --headless --path . --import >/dev/null 2>&1
T=$(mktemp -d)
"$G" --headless --path . -s tests/run.gd >"$T/a" 2>&1 & a=$!
if [ -n "$DISPLAY" ]; then
	"$G" --path . --audio-driver Dummy -s tests/pixels.gd >"$T/b" 2>&1 & b=$!
else
	xvfb-run -a -s "-screen 0 1280x720x24" "$G" --path . --audio-driver Dummy -s tests/pixels.gd >"$T/b" 2>&1 & b=$!
fi
wait $a; ra=$?
wait $b; rb=$?
grep -hE "^(ok|FAIL|[0-9]+ checks|a new face)|SCRIPT ERROR|Parse Error" "$T/a" "$T/b"
# a script error skips checks without failing them, so it counts as a failure
if [ $ra -ne 0 ] || [ $rb -ne 0 ] || grep -q "SCRIPT ERROR" "$T/a" "$T/b" || ! grep -q "0 failed" "$T/a"; then
	echo "something failed"; rm -r "$T"; exit 1
fi
echo "all good"; rm -r "$T"
