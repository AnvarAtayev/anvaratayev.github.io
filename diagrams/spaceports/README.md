# Spaceport diagrams

The article figures are Typst drawings. Earth is drawn with the astro package. Parallels, meridians, and launch orbits use a local copy of the orthographic helpers proposed for astro 0.2.0, because astro 0.1.0 does not draw those yet. The helpers are in https://github.com/AnvarAtayev/astro/pull/1.

The figures follow the distance-to-the-moon diagrams: transparent background, plain text fills, and `dark-invert="true"` so the dark theme inverts them.

Rebuild the SVGs from the repository root, with Typst 0.14 and astro 0.1.0 available to the compiler:

```bash
diagrams/spaceports/build.sh
```

The site serves the compiled SVGs. A normal Hugo build does not run Typst.
