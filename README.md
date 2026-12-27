<h1 align="center">cub3d</h1>

<p align="center"><b><i>A textured raycasting renderer in C, built with MiniLibX.</i></b></p>

<p align="center"><img src="docs/assets/macos-raycast.png" width="100%" alt="Raycast scene with textured leaf walls, colored floor and ceiling, and minimap"></p>

Frame captured directly from the C renderer on Apple Silicon macOS using the included PNG export mode.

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

The macOS build uses a small MiniLibX-compatible backend written in Objective-C with AppKit, CoreGraphics and ImageIO. No X11, XQuartz or OpenGL is needed. Install the Xcode command-line tools (`xcode-select --install`), then build from the repository root.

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

## Render without opening a window

The same framebuffer presented in the macOS window can be exported directly to PNG; this is useful for testing and documentation on headless machines.

```sh
MLX_SCREENSHOT=scene.png ./cub3D map/map.cub
sh tests/macos-smoke.sh
```

The original bundled MiniLibX is kept under `libraries/mlx/` for reference. The new backend implements only the image and input functions used by this project.

Built as a team project at 42 Tokyo. See the [contributors](https://github.com/riceset/cub3d/graphs/contributors).
