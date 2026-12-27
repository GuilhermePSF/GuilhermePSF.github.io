# CV (Typst)

Modular 1-page A4 resume built with Typst.

## Structure

- `main.typ`: Entrypoint with preset selection (`target`) and optional `project-override`
- `data.typ`: Single source of truth for profile, experience, leadership, selectable project catalog, and skills presets
- `template.typ`: Clean layout and reusable components (`cv-header`, `experience-entry`, `project-entry`, `education-entry`, `skills-block`)
- `fonts/`: Bundled `Atkinson Hyperlegible Next` (SIL OFL) Regular, Bold, Italic, and Bold Italic TTF files

## Build

From the repository root:

```bash
# Default systems CV (outputs ../cv.pdf used by the portfolio)
typst compile --font-path cv/fonts cv/main.typ cv.pdf

# Role-specific variants
typst compile --font-path cv/fonts --input target=systems-ai cv/main.typ cv-systems-ai.pdf
typst compile --font-path cv/fonts --input target=networking cv/main.typ cv-networking.pdf
typst compile --font-path cv/fonts --input target=general cv/main.typ cv-general.pdf
```

Or via `package.json`:

```bash
bun run cv
bun run cv:ai
```

## Notes

- Set `private: true` on a project in `data.typ` (and `"private": true` in `../data.json`) to render *Private* instead of a link while its repository is private.
- To pick an exact custom subset of projects, edit `project-override` in `main.typ`.
