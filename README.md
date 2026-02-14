# Resume

Typst-based resume compiled via Docker (devcontainer).

## Prerequisites

- Docker installed and running

## Compile

```bash
docker run --rm -v "$(pwd):/work" -w /work ghcr.io/typst/typst:0.14.2 compile --font-path ./fonts resume.typ
```

With a custom output name:

```bash
docker run --rm -v "$(pwd):/work" -w /work ghcr.io/typst/typst:0.14.2 compile --font-path ./fonts resume.typ Sachin-George-Thomas-Full-Stack-Engineer.pdf
```

## Fonts

Custom fonts are in the `./fonts/` directory. The `--font-path ./fonts` flag tells Typst to load them.

- EB Garamond (body text)
- Font Awesome 6 Free Solid & Brands (icons)
