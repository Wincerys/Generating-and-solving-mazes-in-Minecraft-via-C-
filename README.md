# Minecraft Maze Runner (C++)

> ⚠️ **ACADEMIC INTEGRITY NOTICE**  
> This is a **team university project** completed for **RMIT University - COSC2084: Programming Studio 2**.  
> **DO NOT COPY OR REUSE THIS CODE FOR ACADEMIC SUBMISSIONS.**  
> This repository is public for **employment portfolio purposes only**.

[![Build](https://github.com/Wincerys/Generating-and-solving-mazes-in-Minecraft-via-C-/actions/workflows/build.yml/badge.svg)](https://github.com/Wincerys/Generating-and-solving-mazes-in-Minecraft-via-C-/actions/workflows/build.yml)

A terminal C++17 program that generates mazes, builds them block by block in a live Minecraft world, and solves them, either with the player walking through or with an agent that marks the route. It talks to Minecraft through the [mcpp](https://github.com/rozukke/mcpp) library.

---

## 🎓 Project Information

**Course:** COSC2084 - Programming Studio 2  
**Institution:** RMIT University  
**Project Type:** Group Assignment (Team of 4)

---

## ✨ Features

| Menu | What it does |
|---|---|
| **Generate Maze → Read from terminal** | Reads a base point, dimensions and an `x`/`.` grid from standard input |
| **Generate Maze → Random** | Generates a perfect maze with recursive backtracking |
| **Build Maze in Minecraft** | Teleports the player above the build site, flattens the terrain, and builds the walls |
| **Solve Maze → Solve manually** | Places the player at a random empty cell to find the exit themselves |
| **Solve Maze → Show escape route** | Walks a right-hand wall follower from the player's position, marking each step with lime carpet |
| **Enhancement (`-e`)** | Replaces the wall follower with a breadth-first search that shows the shortest path |
| **Exit** | Restores the terrain the maze replaced |

---

## 👨‍💻 My Contributions (Jatanjeet Singh)

- Flattening the terrain before building
- Building the maze in Minecraft
- Player placement for manual solving
- The "show escape route" wall-follower solver

### Team task allocation

| Task | Contributors |
|---|---|
| Menu navigation | tz-rmit |
| Reading the maze from the terminal, maze data structure | tz-rmit |
| Flattening the terrain | tz-rmit, Jatanjeet |
| Building the maze in Minecraft | tz-rmit, Jatanjeet |
| Player placement (manual solve) | tz-rmit, Jatanjeet |
| Random maze generation (recursive backtracking) | tz-rmit, sukhmans100 |
| Show path to exit (wall follower) | Dhruv-Kathuria, tz-rmit, Jatanjeet, sukhmans100 |
| Undo world modifications (clean-up) | tz-rmit |
| Enhancement 2: shortest path | tz-rmit |

---

## 🛠️ Requirements

- Linux, macOS, or Windows with WSL
- `g++` with C++17, `make`, `cmake`
- A Minecraft Java server running [Spigot](https://www.spigotmc.org/) with the [ELCI](https://github.com/rozukke/ELCI) plugin (listens on port 4711)
- The **mcpp** library, installed from a June 2024 commit. Later versions changed `getHeights()` to return `HeightMap`, which this code doesn't compile against:

```bash
git clone https://github.com/rozukke/mcpp.git && cd mcpp
git checkout f890864fb5b4808392a188dd07fde8794a2bb392
cmake -B build
sudo cmake --build build --target install
```

---

## 🚀 Build and Run

```bash
make                      # builds ./mazeRunner
./mazeRunner              # normal mode
./mazeRunner -e           # enhancements on (shortest-path solver); also -enhance / -enhancements
./mazeRunner -testmode    # deterministic mode used by the tests
make clean
```

Start the Minecraft server and join it before running: the program connects on startup.

---

## 🧪 Tests

`Tests/` holds input/expected-output pairs. Each `.input` file is fed to `./mazeRunner -testmode`, and the output is compared with the matching `.expout`:

```bash
make test        # or ./run_tests.sh
```

The tests need the Minecraft server running too. Actual output goes to `Tests/out/`.

CI compiles the project with `-Wall -Werror` against the pinned mcpp on every push. It can't run the tests because they need a live server.
