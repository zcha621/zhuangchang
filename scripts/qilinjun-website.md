# Linjun Qi bilingual physician website

Chinese: `qilinjun/index.html`; English: `qilinjun/en.html`.

Template: [Read Only by HTML5 UP](https://html5up.net/read-only), adapted under CC BY 3.0. `assets/css/template.css` preserves the template layout. `physician.css` provides Chinese/English typography, colors and responsive layout. Native anchors and the language switch work without JavaScript. Fonts and assets are local; no third-party analytics or form submission.

Content is based on the supplied Chinese job-search CV. Hospital employment is shown as August 2022–August 2026. The user requested past experience only: no current practice, appointment details, personal phone/email, publications, CV download, certificate scans or patient images are published. Update both languages together when facts change. The portrait is the supplied employment photograph.

## Publish

Source lives in `zcha621/zhuangchang/qilinjun`. The separate `zcha621/qilinjun` repository hosts GitHub Pages because each repository supports one Pages site. The existing Zhuang Chang site and its CNAME are unchanged.

From this repository, run:

```powershell
powershell -NoProfile -File scripts/publish-qilinjun.ps1
```

The script uses the existing Git login, clones an ignored publishing checkout under `local/`, copies an explicit public asset list, adds the deployment-only CNAME and .nojekyll, commits and pushes to `main`. It does not delete files. If a public asset is intentionally removed or renamed, review and remove its obsolete copy in the publishing repository separately.

GitHub Pages settings: deploy from branch `main`, folder `/`; custom domain `qilinjun.duckdns.org`; enable HTTPS when its certificate is issued. DuckDNS IPv4 must be `185.199.108.153`. Do not point this domain at the local PC, or run an updater that resets it to the PC's IP.

## Preview

```powershell
python -m http.server 8765 --bind 127.0.0.1 --directory qilinjun
```

Visit `http://127.0.0.1:8765/` and `http://127.0.0.1:8765/en.html`.
