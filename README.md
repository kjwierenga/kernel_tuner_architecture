# Architecture model

**Live site, hosted on GitHub Pages:** <https://kjwierenga.github.io/kernel_tuner_architecture/>

`workspace.dsl` is a [C4 model](https://c4model.com) of Kernel Tuner in [Structurizr DSL](https://docs.structurizr.com/dsl). It has a system context view, a container view, a component view of the `kernel_tuner` package, and two dynamic views (a `tune_kernel` call and parallel tuning).

## Viewing

Start the viewer with Structurizr:

```sh
docker run -it --rm -u "$(id -u):$(id -g)" -e PORT=8080 -p 8080:8080 -v "$PWD":/usr/local/structurizr structurizr/structurizr:2026.05.22 local
```

Then open <http://localhost:8080>.

## Validating and exporting

```sh
docker run --rm -v "$PWD":/work -w /work structurizr/structurizr:2026.05.22 validate -workspace workspace.dsl
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD":/work -w /work structurizr/structurizr:2026.05.22 export -workspace workspace.dsl -format mermaid -output out
```

The Mermaid export produces flowcharts, not Mermaid `C4Context` syntax. Other export formats include `plantuml` and `dot`.

## Static site

The diagrams are published as a static site on GitHub Pages: <https://kjwierenga.github.io/kernel_tuner_architecture/>.

GitHub Pages serves the folder `docs/` on the `main` branch. The folder `docs/` is generated from `workspace.dsl`. Do not edit it by hand.

To update the site after you change `workspace.dsl`:

1. Check the model:

   ```sh
   docker run --rm -v "$PWD":/work -w /work structurizr/structurizr:2026.05.22 validate -workspace workspace.dsl
   ```

2. Export the site:

   ```sh
   docker run --rm -u "$(id -u):$(id -g)" -v "$PWD":/work -w /work structurizr/structurizr:2026.05.22 export -workspace workspace.dsl -format static -output docs
   touch docs/.nojekyll
   ```

3. Commit `workspace.dsl` and `docs/` together, then push. GitHub Pages updates the site in about a minute.

The file `docs/.nojekyll` tells GitHub Pages to serve the files as they are.

The site is public. Do not put private data in the model.

## Keeping it current

Update the model when you add or rename a module in `kernel_tuner/` (a new backend or runner, for example). Individual strategies, backends and observers are intentionally not modelled one by one.

## License

Copyright 2026 Netherlands eScience Center. The model and the documents in this repository use the [Apache License 2.0](LICENSE).

The folder `docs/` also holds files from Structurizr and from other libraries. These files keep their own licenses.
