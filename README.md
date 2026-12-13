# gddb_vram — GPU VRAM Texture Budget Estimator

A lightweight zero-dependency GPU VRAM texture memory estimator for BC7, BC1/DXT1, ASTC 4x4/6x6/8x8, and RGBA8 textures with mipmap overhead.

Built as an open-source companion library for [GameDevDB](https://gamedevdb.com), the curated directory of indie games, AI games, and game development tools.

## Interactive Calculators & Resources

- [GameDevDB — Indie Games & Dev Tools Directory](https://gamedevdb.com)
- [GPU VRAM Texture Budget Calculator](https://gamedevdb.com/free-tools/vram-texture-budget-calculator)
- [Sprite Sheet Grid Calculator](https://gamedevdb.com/free-tools/sprite-sheet-grid-calculator)
- [Steam Revenue & Royalty Calculator](https://gamedevdb.com/free-tools/steam-revenue-royalty-calculator)
- [Browse Curated Indie Games](https://gamedevdb.com/games)
- [Game Development Tools Directory](https://gamedevdb.com/tools)

## Quick Reference

| Resolution | RGBA8 (Mipmaps) | BC7 / ASTC 4x4 (Mipmaps) | BC1 / DXT1 (Mipmaps) |
| --- | --- | --- | --- |
| 1024 x 1024 | 5.33 MiB | 1.33 MiB | 0.67 MiB |
| 2048 x 2048 | 21.33 MiB | 5.33 MiB | 2.67 MiB |
| 4096 x 4096 | 85.33 MiB | 21.33 MiB | 10.67 MiB |

## License

MIT — [GameDevDB](https://gamedevdb.com)
