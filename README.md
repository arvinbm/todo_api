# TODO API

A small REST API for a to-do list, written in Haskell with [Scotty](https://hackage.haskell.org/package/scotty) and [Aeson](https://hackage.haskell.org/package/aeson). It builds on my command-line [TODO List](https://github.com/arvinbm/todo_list) and reuses the same pure task logic, now served over HTTP as JSON.

## Endpoints

| Method | Path | What it does |
|---|---|---|
| `GET` | `/tasks` | Returns every task as a JSON array |
| `POST` | `/tasks` | Adds a task from a JSON body and saves the list |

Each task has a `description`, a `done` flag and a `priority` (`Low`, `Normal` or `High`).

## How to run

You need GHC and cabal (easiest via [GHCup](https://www.haskell.org/ghcup/)). Then:

```bash
cabal run
```

The server listens on `http://localhost:3000`.

```bash
# Add a task
curl -X POST http://localhost:3000/tasks \
  -H "Content-Type: application/json" \
  -d '{"description": "buy milk", "done": false, "priority": "High"}'

# List tasks
curl http://localhost:3000/tasks
```

## How it works

- **`app/Tasks.hs`** holds the pure core: the `Task` and `Priority` types and the functions that add, complete, remove and sort tasks. The types derive `Generic`, so Aeson can turn them into JSON and back with no hand-written code.
- **`app/Main.hs`** is the web layer. It loads saved tasks at startup, keeps the current list in an `IORef`, and writes the whole list to `tasks.txt` after each change, so tasks survive a restart.

## Project structure

- `app/Main.hs` — Scotty routes, loading and saving
- `app/Tasks.hs` — task types and pure task functions
- `todo-api.cabal` — project definition and dependencies
- `tasks.txt` — your saved tasks (created on first save, not checked into git)
