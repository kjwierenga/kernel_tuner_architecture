# Making of

This file tells how the model was made with Claude Code. It lists the main prompts, in order. The model began in `doc/architecture` in the Kernel Tuner repository. It now lives in this repository.

## Prompts

1. **"Would it make sense to create a C4/structurizer model for KernelTuner?"**
   Claude read the repository layout and said yes. It advised levels 1 to 3 only (context, container, component), plus two dynamic views. It also warned that a model goes out of date if nobody owns it.

2. **"Yes, draft it in doc/architecture."**
   Claude read `design.rst` and the module imports. Then it wrote `workspace.dsl` and a short `README.md`.

3. **"I want to use the mermaid plugin to preview C4 diagrams. Is it the same DSL?"**
   No. Mermaid C4 is a different syntax. The Structurizr Mermaid export makes flowcharts, not C4 diagrams.

4. **"Which extension do you recommend? Preferably not Java based."**
   Claude searched the web and found no clear answer. You chose the Cornifer extension. It runs the Structurizr image in Docker, so the host needs no Java.

5. **Fixing the preview.**
   The prompts were short error reports. Claude read the logs and fixed each cause.

6. **"Can we host the Structurizr viewer on Netlify?"**
   Not the server. But the Structurizr image can export a static site.

7. **"Generate static files locally and deploy with Netlify. Name the project ktc4-<random string>."**
   Claude exported the site and created the project. Then it deployed the site. Later, we removed the Netlify project. The plan is to use GitHub Pages.

8. **"Add a small section about deploying on Netlify to the README, in ASD-STE100 (80% of the way)."**
   And then this file.

## Lessons

- Validate the DSL with the real Structurizr parser. Claude wrote the first draft without one, and it had an error.
- Ask Claude to read the logs. Do not guess the cause.
- Check the model against the code. Claude built it from the design document and the imports, not from every module.
