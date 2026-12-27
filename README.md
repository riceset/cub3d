<h1 align="center">cub3d</h1>

<p align="center"><b><i>A textured raycasting renderer in C, built with MiniLibX.</i></b></p>

<p align="center"><img src="docs/assets/macos-raycast.png" alt="Actual textured first-person raycast and minimap" width="760"></p>

*Actual raycast framebuffer exported by the native macOS implementation in [PR #27](https://github.com/riceset/cub3d/pull/27).*


## Overview

This 42 team project explores how a two-dimensional map can be rendered from a first-person perspective. It implements raycasting, textured walls, a minimap, player movement and collision detection, and validation of the map configuration.

## How it works

```mermaid
flowchart LR
  Map[".cub map and BMP textures"] --> Parse["Parse and validate"]
  Parse --> Player["Player position and direction"]
  Player --> Rays["Cast rays against walls"]
  Rays --> Render["Render textured wall columns"]
  Render --> Window["MiniLibX window and minimap"]
```

## Build and run

The included MiniLibX uses macOS AppKit and OpenGL. Install the Xcode command-line tools, then build from the repository root.

```sh
git clone https://github.com/riceset/cub3d.git
cd cub3d
make
./cub3D map/map.cub
```

The target executable is `cub3D` (capital D). Run it from the repository root so the relative texture paths resolve.

| Key | Action |
| --- | --- |
| W / S | Move forward / backward |
| A / D | Rotate left / right |
| Esc | Exit |

## Map format

A `.cub` file specifies four directional wall textures, floor and ceiling colors, and the map grid. See [map/map.cub](map/map.cub) and [map/error/](map/error/) for valid and invalid examples.

```text
NO ./test.bmp
SO ./test.bmp
WE ./test.bmp
EA ./test.bmp
F 144,238,144
C 221,160,221
```

The player starts at a directional marker in the grid. The implementation validates map boundaries and texture/color definitions before rendering.

> [!NOTE]
> The project uses legacy OpenGL via MiniLibX. If the program builds but the renderer does not initialize, check OpenGL compatibility on your macOS version.

Built as a team project at 42 Tokyo. See the [contributors](https://github.com/riceset/cub3d/graphs/contributors).
