# SlimStrip

[Español](README.es.md)

Addon for WoW Forever (client 1.60, Interface 16001), made by [GG Forge](https://gg-forge.com/en/?ref=slimstrip). In English, Spanish and Portuguese.

One thin line with your gold, the durability of your most worn piece, free bag slots, FPS and latency. It turns yellow and red when something needs attention.

## Usage
- Drag it to move it. Right-click or `/strip`: choose what it shows and lock it.
- Mouse over: your exact gold and what you earned or spent this session.

The minimap button opens the options; you can hide it there.

## Lightweight
Gold, durability and bags only update when they change. FPS and latency are read every 2 seconds, and not at all if you hide them. The options window is created the first time you open it.

## Development
```
cd tools && npm ci && cd ..
node tools/check.js
node tools/test.js
```
Releases are published to CurseForge and Wago by pushing a `vX.Y.Z` tag (see `docs/publicar.md`).
