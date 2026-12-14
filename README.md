<p align="center"><img src="docs/img/logo.svg" width="96" alt="" /></p>

<h1 align="center">pdfh</h1>

<p align="center">
  <a href="https://github.com/iax7/pdfh/actions/workflows/rubocop-analysis.yml"><img src="https://github.com/iax7/pdfh/actions/workflows/rubocop-analysis.yml/badge.svg" alt="RuboCop" /></a>
  <a href="https://rubygems.org/gems/pdfh"><img src="https://img.shields.io/gem/v/pdfh?labelColor=fff&label=version" alt="Gem version" /></a>
  <img src="https://img.shields.io/badge/ruby-%E2%89%A5%203.2-CC342D?style=flat&logo=ruby&logoColor=white" alt="Ruby 3.2 or newer" />
  <img src="https://img.shields.io/badge/license-MIT-08C?style=flat" alt="License: MIT" />
  <a href="https://conventionalcommits.org"><img src="https://img.shields.io/badge/Conventional%20Commits-1.0.0-FE5196?style=flat&logo=conventionalcommits&logoColor=00&labelColor=fff" alt="Conventional Commits" /></a>
</p>

<h2 align="center">Drop the PDFs. Get them sorted.</h2>

<p align="center">
  pdfh reads every PDF in your download folders, works out what it is from its
  <em>text</em> — not its filename — and copies it into the right year under the
  name you chose.
</p>

<h3 align="center"><a href="#quick-start"><ins>Get started</ins></a> &nbsp;·&nbsp; <a href="docs/configuration.md"><ins>Configuration →</ins></a> &nbsp;·&nbsp; <a href="docs/development.md"><ins>Development →</ins></a></h3>

<p align="center">
  <a href="docs/img/demo.gif"><img src="docs/img/demo.gif" alt="pdfh listing document types, previewing a dry run and copying three PDFs into year folders" width="860" /></a>
</p>

## Features

### Matched by content, not by filename

A `re_id` regex runs against the extracted text, so `SCAN_0001.pdf` is recognised as your bank statement. A file that matches several document types is skipped with a warning instead of being guessed.

[Document types →](docs/configuration.md#document-types)

### Dates become folders and names

`re_date` pulls the date out of the text and every placeholder (`{period}`, `{year}`, `{quarter}`, …) is computed from it. The layout of your archive lives in the config, not in the code.

[Placeholders →](docs/configuration.md#placeholders)

### Look before you touch

`--dry` prints exactly what a real run would do and writes nothing. A successful run backs your original up as `*.bkp` in place.

[CLI options →](docs/configuration.md#cli-options)

**Also in the box:**

- **Companion files**: a `cuenta.xml` next to `cuenta.pdf` travels with it, renamed to match.
- **Safe re-runs**: originals become `*.bkp`, which the next scan no longer picks up.
- **One shot, no daemon**: run it from cron, a timer, or by hand.
- **Verbose mode**: `pdfh -v` shows the options used, the destination path and each match.
- **No cloud**: a YAML file, your folders, and `pdftotext`.

---

## Requirements

Ruby **>= 3.2**, `pdftotext` and `qpdf` on `PATH`. No other services.

```bash
gem install pdfh

# pdftotext (xpdf on macOS, poppler elsewhere)
brew install xpdf                 # macOS
sudo apt install poppler-utils    # Debian/Ubuntu
sudo dnf install poppler-utils    # Fedora
sudo pacman -S poppler            # Arch
```

## Quick start

Write a config at `~/.config/pdfh.yml`, `~/pdfh.yml`, or wherever `PDFH_CONFIG_FILE` points (pdfh creates a template at `~/pdfh.yml` on first run):

```yaml
---
lookup_dirs: [~/Downloads]
destination_base_path: ~/PDFs   # must exist
document_types:
  - name: My Bank
    re_id: 'Account ID: 12334-\w{3}'
    re_date: '(?<d>\d{2})/(?<m>\d{2})/(?<y>\d{4})'
    store_path: "{year}/bank_docs"
    name_template: '{period} {name}'
```

Then look, then do it:

```bash
pdfh --dry
pdfh
```

Upgrading from v3? The config format changed: `re_id` now matches the PDF **text**. Old configs are not compatible.

## Docs

- [Configuration](docs/configuration.md): document types, placeholders, date regexes, CLI options, file locations.
- [Development](docs/development.md): tests, lint, release and the demo recording.

---

<p align="center">
  <sub>pdfh is open source under the <a href="LICENSE">MIT License</a>. Bug reports and PRs welcome at <a href="https://github.com/iax7/pdfh">iax7/pdfh</a>; everyone here follows the <a href="CODE_OF_CONDUCT.md">code of conduct</a>.</sub>
</p>
