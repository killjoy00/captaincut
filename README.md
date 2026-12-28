# Captain's Cut

Godot 4.7. Step 1 of the build order in [EXECUTION.md](EXECUTION.md): the style. The design is in [DESIGN.md](DESIGN.md).

Open the project and press play. Click a star to change their face and hear a line. Nothing else works yet.

- `text/text.json` holds every word, plus the facts each line came from.
- `src/palette.gd` holds the four colors.
- `src/block.gd` is the carving tool. `src/letters.gd` is the alphabet.
- `src/stars/` has one file per star. `src/items.gd` and `src/room.gd` draw the rest.

After review the paper went from dirty yellow to bone, the wall went blue, and the faces became plain shapes. Keep those over what EXECUTION.md says.

Checks (set `GODOT` if the binary isn't called `godot4`):

```bash
tests/run.sh
```

Review pictures (`guide`, `screen`, `faces`, `black`, `items`, or `moods nan`):

```bash
godot4 --path . -s tools/shoot.gd -- faces out.png
```
