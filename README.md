# Container Image Mirrors

Third-party container images that litebitus projects use, mirrored to `ghcr.io/litebitus` at pinned versions.

## Features

- Each listed image is copied, every platform included, to its mirror under `ghcr.io/litebitus`.
- A mirror already present is left as it is, so a version is copied once.
- Each mirror's package names this repo as its source.

## Images

The `mirrored-images` target in the [Makefile](Makefile) lists each source image beside its mirror, one pair per line.

## Usage

A project pins the mirror, never the source:

```make
MOTO_IMAGE = ghcr.io/litebitus/motoserver/moto:5.2.6
```

## Development

| Target | Does |
|---|---|
| `make mirrored-images` | prints each source image and its mirror |

### Mirroring

The `Mirror images` workflow runs on a push to `main` that changes the list or the workflow, and when dispatched by hand. A new mirror's package grants this repo Write under the package's "Manage Actions access" for later versions to be pushed.
