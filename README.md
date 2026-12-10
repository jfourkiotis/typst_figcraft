# FigCraft Rocky 9 builds

This repository builds [FigCraft](https://github.com/storytold/figcraft), the native Rust design and prototyping app, on Rocky Linux 9. The build host pins the runtime floor to Rocky 9's glibc 2.34; upstream Linux releases are built on Ubuntu 22.04 and require glibc 2.35.

The MIT license in this repository covers its release workflow, packaging scripts, and Typst showcase. It does not replace FigCraft's upstream licenses or the separate licenses of bundled Typst packages.

Each GitHub Release contains:

- `figcraft-<version>-linux-x86_64.tar.gz`: FigCraft and its command-line tools, packaged by the upstream Linux packager from a Rocky 9 build.
- `figcraft-<version>-typst-linux-x86_64.tar.gz`: the official Typst x86-64 musl CLI, a pinned package cache, and the Typst showcase document.
- SHA-256 checksums for both archives.

The app is built from the upstream `storytold/figcraft` source at a stable tag. Set the `source_ref` workflow input to choose another stable tag. A `v*` tag in this repository builds that upstream tag by default (the leading `v` is removed).

## Release locally

The FigCraft build must run on Rocky Linux 9 x86-64 with Rust stable and the GUI development libraries installed. Check out `storytold/craft-fonts` at the upstream release workflow's pinned revision into `/path/to/figcraft-source/craft-fonts`, then run `scripts/build-figcraft-rocky9.sh /path/to/figcraft-source`. To assemble the Typst bundle, run `scripts/build-typst-bundle.sh /path/to/typst /path/to/output [FIGCRAFT_VERSION]` on Linux x86-64; the compiler needs network access once to populate the package cache.

The Typst showcase pins its package versions in `docs/showcase.typ`. Packages remain third-party software under their respective licenses.

## Upstream

FigCraft source and project documentation: [storytold/figcraft](https://github.com/storytold/figcraft). This distribution project does not claim ownership of FigCraft.
