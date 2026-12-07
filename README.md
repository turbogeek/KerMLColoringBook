# The KerML Coloring Book: models and site

Every model from *The KerML Coloring Book* by Daniel Brookshier, one file each, sorted by stop,
plus the book's web page.

- Web page: https://turbogeek.github.io/KerMLColoringBook/ (after GitHub Pages is turned on)
- Download all models: the newest [release](https://github.com/turbogeek/KerMLColoringBook/releases), or the
  **Download all the models** button on the web page

## What is here

| Path | What |
|---|---|
| `models/stop-NN-name/` | The models from one stop. Each folder has a README listing its files. |
| `models/stops.json` | The list of stops and files the web page reads. |
| `site/` | The web page: `index.html`, `style.css`, `stops.js`, and the character art in `img/`. |
| `tools/Publish.java` | Zips `models/`, `README.md` and `LICENSE` into one download. |
| `.github/workflows/publish.yml` | Runs the zip tool and publishes the page on every push to `main`, and attaches the zip to each release. |

## Publish the zip yourself

You need a JDK 17 or newer. From the repository root:

```
java tools/Publish.java 1.0
```

This writes `dist/KerMLColoringBook-models-1.0.zip` and its `.sha256`. The same files always give the same zip.
Add `--site _site` to also copy it to `_site/downloads/KerMLColoringBook-models.zip`, the link the web page uses.

## Updating the models

The book's sources live in the ModelUniverse repository (`kerml-coloring-book/`). The files here are managed
separately: change them here, or copy a fresh set from the book with

```
python3 ../ModelUniverse/kerml-coloring-book/src/site_export.py .
```

then review the diff and commit. Character art comes from `src/site_art.py` in the same place.

## Checking a model

Every model passes both the [SysML v2 Pilot Implementation](https://github.com/Systems-Modeling/SysML-v2-Pilot-Implementation)
and [sysmlv2-validator](https://github.com/turbogeek/sysmlv2-validator).

KerML, SysML, UML and OMG are trademarks of EDM Association (EDMA). This project is not published or endorsed by EDMA.
Models are MIT licensed (see LICENSE).
