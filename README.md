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

All content (jobs, projects, links) lives in `lib/data/portfolio_data.dart`.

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
