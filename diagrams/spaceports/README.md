# Spaceport diagrams

The article figures are Typst drawings. Earth is drawn with the astro package. Latitude parallels and launch orbits use the small helpers in `sphere.typ`, because astro 0.1.0 does not draw those yet. The same helpers are proposed in https://github.com/AnvarAtayev/astro/pull/1.

Rebuild the SVGs from the repository root, with Typst 0.14 and astro 0.1.0 available to the compiler:

```bash
typst compile diagrams/spaceports/latitude.typ content/images/posts/general/spaceports/latitude.svg
typst compile diagrams/spaceports/launch-profiles.typ content/images/posts/general/spaceports/launch-profiles.svg
```

The site serves the compiled SVGs. A normal Hugo build does not run Typst.
