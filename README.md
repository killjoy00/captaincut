# Captain's Cut

Godot 4.7. Step 1 of the build order in [EXECUTION.md](EXECUTION.md): the style. The design is in [DESIGN.md](DESIGN.md).

Open the project and press play. Click a star to change their face and hear a line. Nothing else works yet.

- `text/text.json` holds every word, plus the facts each line came from.
- `src/palette.gd` holds the four colors.
- `src/block.gd` is the carving tool. `src/letters.gd` is the alphabet.
- `src/stars/` has one file per star. `src/items.gd` and `src/room.gd` draw the rest.

## Style

Chosen on 2026-12-28: the cut-open ship, sketch 3 in `tools/layouts.gd` (the `hold` function). It is not built, and building is on hold. The game still opens on the old table screen, which was turned down for being cluttered and dull.

- You look into the side of the ship. Black hull, blue sky, black sea.
- One room for each star, with their loot stacked beside them. The fourth room is the captain's.
- Whole figures, plain shapes, small faces.
- Each piece of loot is one plain sign you can name at a glance.
- The debt is on the sail. Speech is cut straight into the sky, with no balloon.
- Four flat colors, in `src/palette.gd`. The paper is bone.

Where EXECUTION.md disagrees (yellow paper, everyone behind a table), this wins.

To see the sketches (writes `layout1.png` to `layout3.png` into a folder that exists):

```bash
godot4 --path . -s tools/layouts.gd -- /tmp
```


Checks (set `GODOT` if the binary isn't called `godot4`):

```bash
tests/run.sh
```

Review pictures (`guide`, `screen`, `faces`, `black`, `items`, or `moods nan`):

```bash
godot4 --path . -s tools/shoot.gd -- faces out.png
```
