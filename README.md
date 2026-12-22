# Portfolio

### Note:
`If you use this, please give credit to me. This iteration of my website took a significant amount of time and work to construct and design.`

Live : https://portfolio-b1887.web.app/

Inspiration : https://brittanychiang.com/

## Develop

Requires Flutter 3.50+ (stable).

```bash
flutter pub get
flutter run -d chrome
```

All content (jobs, projects, links) lives in
`lib/data/content/portfolio_content.dart`.

## Structure

```
lib/
  main.dart            entry point
  app/                 MaterialApp, scroll behaviour
  core/                theme tokens, breakpoints, link launcher
  data/
    models/            plain immutable models (Job, FeaturedProject, ...)
    content/           the site's content
  features/home/
    state/             HomeSection enum, NavBarController
    sections/          one widget per page section
    widgets/           widgets used only by the home page
  shared/widgets/      reusable widgets (Hoverable, ExternalLink, Reveal, ...)
```

Dependencies point one way: `features` → `shared` → `core` / `data`.
`flutter analyze` (strict) and `flutter test` must pass before merging.

## Deploy

Pushing to `main` builds and deploys to Firebase Hosting through GitHub Actions
(`.github/workflows/deploy.yml`). Pull requests only build and test.

No secret is needed: the workflow signs in to Google with Workload Identity
Federation as `github-deployer@portfolio-b1887.iam.gserviceaccount.com`
(Firebase Hosting Admin), and only this repository is trusted.

Manual deploy:

```bash
flutter build web --release --wasm
firebase deploy --only hosting
```
