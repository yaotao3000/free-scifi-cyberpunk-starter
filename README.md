# Orbital 07 · Free Sci-Fi & Cyberpunk Starter

Fly a starship console in Godot or use the individual PNGs, SVGs and WAVs in your own engine. This MIT edition contains one complete setup, including the commander, bridge and Orbital Cyan HUD.

![Free Orbital Cyan console with the commander, bridge and eight sound pads](bridge.png)

## Play in a minute

1. Download the [v1.0.0 ZIP](https://github.com/yaotao3000/free-scifi-cyberpunk-starter/releases/tag/v1.0.0) and extract it in full.
2. Open `godot/project.godot` in Godot 4.7 and press F5. Keep the sibling asset folders in place.
3. Press 1–8 for sounds. Try the bridge hum on 8 and press Space to stop it.

| Folder | Free contents |
| --- | --- |
| ui | 53 pieces, 9-slice margins, an atlas and a Godot theme |
| icons | 32 SVG icons, 192 PNGs in three colors at two sizes, atlases and an energy frame |
| art | Commander, comms cards, tokens and a full HD bridge |
| audio | 40 stereo WAVs including five loops |
| godot | Console demo with eight interactive sound pads |

[Play the browser sound pads](https://small-hours-assets.vercel.app/scifi-starter-pack#bridge) · [See the $9.90 Pro Suite on itch.io](https://yaotao3000.itch.io/free-scifi-cyberpunk-starter-pack)

Pro adds three HUDs, three crew members and three locations, bringing the totals to 160 icons and 200 sounds. The MIT license here applies only to the GitHub starter.

## Import details


Each ui folder has 53 PNGs, separate editable SVGs, atlas.png, slices.json
and a self-contained theme.tres. Copy the .tres into your project and drag
it onto a Control's Theme property. It styles buttons, panels, progress
bars, inputs, checkboxes and sliders. Access other styles with
    theme.get_stylebox("skill_ready", "Console")
In slices.json, rect is [x,y,width,height] in atlas pixels from top left.
Margins are [left,top,right,bottom] for the individual PNG or atlas region.
Keep the corners fixed. Use the original size on small symbols. For short
health or shield bars, clip a full-size fill texture as the value drops.

### Icons and illustrations
Change the stroke in any white SVG, or use a transparent cyan, amber or
white PNG. icons/manifest.json maps names to cells in all six sheets.
Energy frames are separate overlays for slots. Portraits come in 1024,
512 and 256 px. Each has two 768 px comms variants and two circular tokens
in both 512 and 256 px. Each scene includes a full HD PNG and a smaller
JPEG at the same resolution.

### Sound
48 kHz, 16-bit stereo PCM WAV. audio/index.json lists seconds, SHA-256,
16x oversampled peak in dBTP and loop status. Enable full-file looping
for 08_ambient_loops in your engine, with no gap or trimming. Other files
are one-shots. Leave mixer headroom when layering multiple sounds.
Use the PNG and WAV files directly in engines like Unity or Unreal. Only
Godot has a sample project. No plug-ins are needed.

## Production and licensing

Gemini generated the commander portrait and bridge illustration. A human selected and reviewed both images. The cards and tokens derive from the portrait. We generated UI, icons and DSP sounds locally using original scripts. AI assisted with documentation and preparation of this release.

Commercial use is allowed under [MIT](LICENSE). Retain the copyright and license notice when distributing copies or substantial portions. The store ZIP carries its own commercial-use terms.

## Interactive Browser Showroom & Complete Editions

- **[Live 3D GLB Showroom & 15 Playable RPG UI Demos](https://small-hours-assets.vercel.app/playground)** — test modular 0% AI Blender 3D worlds and RPG/Sci-Fi UI kits live in your browser.
- **[Orbital Deck Sci-Fi RPG UI ($5.99 Winter Sale)](https://small-hours-assets.vercel.app/orbital-deck-scifi-rpg-ui)** & **[Lantern & Parchment Fantasy RPG UI ($5.99 Winter Sale)](https://small-hours-assets.vercel.app/lantern-parchment-fantasy-rpg-ui)**.
- **[Complete 5-Pack RPG & UI Creator Bundle ($19.99, Save 64%)](https://itch.io/s/236918/small-hours-complete-rpg-ui-creator-bundle-5-packs)** · **[256 Hand-Painted RPG Icons Mega Bundle ($9.99, Save 59%)](https://itch.io/s/237689/256-hand-painted-rpg-icons-mega-bundle-4-packs)**.
- **[Free 0% AI Stylized 3D Sci-Fi Starter ($0 on Fab)](https://small-hours-assets.vercel.app/free-scifi-station-starter)** — 12 procedural Blender 3D pieces with 2K PBR & commercial license.
