# Tim Möbus's website

Jekyll source for [moebustim.github.io](https://moebustim.github.io). The repository contains pages, templates and assets intended for publication. Generated site directories and private working material stay local.

## Setup and local preview

Install Ruby **3.2 or newer**, Bundler and Git. The locked dependencies include Active Support 8, which requires Ruby 3.2 or newer. From the repository root:

```powershell
bundle install
powershell -NoProfile -File scripts/preview.ps1
```

The preview listens on `http://127.0.0.1:4000/` and writes to `_site-preview/`. Stop it with Ctrl+C. This directory is ignored by Git and excluded from the production build.

To generate the production site locally:

```powershell
powershell -NoProfile -File scripts/build.ps1
```

The production build writes to `_site/` with `https://moebustim.github.io` as the site URL. `_site/` is generated output and is not committed. The wrappers run Jekyll through Bundler; they do not deploy the site.

## Maintaining content

- `_pages/index.md`, `cv.md`, `projects.md` and `talks.md`: homepage, CV, research/code projects and talks.
- `_pages/image-rights.md` and `LICENSE-CONTENT`: public content and image-use notices.
- `_config.yml`: site URL, affiliations and contact/social settings.
- `_layouts/` and `_includes/`: HTML templates and responsive-image rendering.
- `assets/css/style.css` and `assets/js/`: styling and browser behaviour.
- `assets/images/`: published images and favicons, with simple filenames such as `profile.jpg` and `time-dep-learning-400.jpg`.
- `_data/images.json`: mapping from logical image source keys to published variants and dimensions.
- `_data/image_rights.json`: verified image attribution and rights information.

Keep YAML front matter valid, use the existing structure for new entries, and update the relevant page's `last_updated` field. Add a talk recording through its `youtube_id`; use a project's `zenodo_url` field for its archive link. Check the local preview after changes, including narrow screens, navigation, mathematics and image loading.

## Images and private working files

The checked-in web images and favicons are sufficient for a normal Jekyll build. A fresh clone can build without `privat/`, Python or the image tools' private inputs.

Original image inputs, the favicon master, local audit notes and backups belong in the ignored and Jekyll-excluded `privat/` directory. The image tools expect this layout by default:

```text
privat/
  assets/images/          Original profile and project images
  scripts/favicon-master.png
```

The source keys in `_data/images.json` identify those inputs; they are not an instruction to publish the originals. Ordinary Jekyll builds do not run the image tools. The public `assets/images/profile.jpg` is the sanitized web copy; its original input remains under the private root.

For deliberate asset regeneration on Windows, install Python 3 and run:

```powershell
powershell -NoProfile -File scripts/optimize_images.ps1
powershell -NoProfile -File scripts/export_favicons.ps1
```

`optimize_images.ps1` regenerates project variants and invokes `optimize_profile.py` for the portrait. The Python helper can also run independently. The tools preserve original inputs and update the published assets/manifests. Review obsolete variants before removing them, then rebuild and verify the resulting pages.

To keep private inputs outside the checkout, set `WEBSITE_PRIVATE_DIR` or supply an explicit private root:

```powershell
$env:WEBSITE_PRIVATE_DIR = 'D:\WebsitePrivate'
powershell -NoProfile -File scripts/optimize_images.ps1
powershell -NoProfile -File scripts/export_favicons.ps1 -PrivateRoot 'D:\WebsitePrivate'
python scripts/optimize_profile.py --private-root 'D:\WebsitePrivate'
```

An explicit `-PrivateRoot` or `--private-root` overrides the environment variable; otherwise the default is `<repository>/privat`. The same relative input layout applies at the chosen root. Optional `-OutputRoot` or `--output-root` selects an isolated output tree; normal output goes to the repository. Missing private inputs produce an error rather than falling back to public originals.

Keep personal paths, credentials and private permission records out of committed files. `.gitignore` prevents new files from being tracked; Jekyll exclusions control website output. Moving or deleting a previously committed file does not remove its earlier public Git history.

## Deployment

GitHub Pages builds the Jekyll source from `main`; commit source changes and the assets needed by the site, not `_site/`, `_site-preview/` or `privat/`. The existing Pages workflow checks out the repository, builds with Jekyll and deploys its generated artifact. A push to the publishing branch can update the public website.

Before publishing, run the production build, review `git diff` and `git status`, and check that generated pages use the production URL. After an intended deployment, check the [Pages workflow](https://github.com/moebustim/moebustim.github.io/actions/workflows/pages/pages-build-deployment) and the live site. Dependencies are declared in `Gemfile` and pinned in `Gemfile.lock`; verify a Jekyll build after changing them.

## Credits and licences

The original academic website template was created by [Paul Gondolf](https://paul-the-wizord.github.io), with adaptations by Tim Möbus.

- Template and code: [MIT licence](LICENSE-CODE), preserving the copyright notices for Paul Gondolf and Tim Möbus.
- Original personal content and third-party material: [LICENSE-CONTENT](LICENSE-CONTENT) and the [image-rights notice](https://moebustim.github.io/image-rights/). Existing publication/software licences and statutory permissions remain applicable. The profile photograph is reproduced with permission; the site does not claim Tim's ownership or authority to sublicense it.
