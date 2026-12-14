# Configuration

pdfh reads one YAML file. It is looked up in this order, and a template is
written to `~/pdfh.yml` on first run if none exists:

1. `$PDFH_CONFIG_FILE`
2. `./pdfh.yml`
3. `$XDG_CONFIG_HOME/pdfh.yml` (default `~/.config/pdfh.yml`)
4. `~/pdfh.yml`

`destination_base_path` must already exist. A `lookup_dirs` entry that is
missing is reported and skipped; the rest of the run continues.

```yaml
---
lookup_dirs:                   # Directories where all PDFs will be analysed
  - ~/Downloads
destination_base_path: ~/PDFs  # Where matched documents are copied (MUST exist)
document_types:
  - name: My Bank                         # Type name, also shown by --list-types
    re_id: 'Account ID: 12334-\w{3}'      # [OPTIONAL] RegEx against the PDF text
    re_date: '\d{1,2} de (\w+) de (\d+)'  # Date RegEx, against the PDF text
    store_path: "{year}/bank_docs"        # Relative path to copy the document into
    name_template: '{period} {name}'      # [OPTIONAL] New filename
```

## Document types

Each entry in `document_types` is tried against the extracted text of every PDF,
in order:

1. `re_id` must match. When it is absent, the type `name` is used as the regex.
2. `re_date` must match, or the document is skipped.
3. A PDF that matches **more than one** type is skipped with a warning naming the
   candidates — pdfh does not guess.
4. The first full match wins: the PDF is copied, renamed and its companions
   follow.

The `id` shown by `pdfh --list-types` is derived from the name (lowercase, spaces
to dashes), so `My Bank` lists as `my-bank`.

## Placeholders

`store_path` and `name_template` accept:

| Placeholder | Description | Example |
| --- | --- | --- |
| `{original}` | Original filename | `MyBankDocument2.pdf` |
| `{period}` | Year-Month | `2022-07` |
| `{year}` | Year | `2022` |
| `{month}` | Month | `07` |
| `{day}` | Day (if captured) | `01` |
| `{quarter}` | Quarter (Q1-Q4) | `Q3` |
| `{bimester}` | Bimester (B1-B6) | `B4` |
| `{name}` | Document type name | `My Bank` |

Everything except `{original}` and `{name}` comes from the date captured by
`re_date`.

## Date extraction

| Date text | RegEx | Captured |
| --- | --- | --- |
| `01/02/2025` | `(?<d>\d{2})\/(?<m>\d{2})\/(?<y>\d{4})` | d: `01` m: `02` y: `2025` |
| `072025 -` | `(?<m>\d{2})(?<y>\d{4}) -` | m: `07` y: `2025` |
| `31 de julio de 2025` | `\d{1,2} de (\w+) de (\d+)` | month: `julio` year: `2025` |

Named captures `y`, `m` and `d` are supported. Without named captures the groups
are read in order: `month`, `year`.

## What happens to your files

- The PDF is copied to `<destination_base_path>/<store_path>/<name_template>.pdf`.
- Companion files sharing the PDF's stem (`cuenta.xml` for `cuenta.pdf`) are
  copied with the new name; an `_unlocked` suffix is ignored when looking for
  them.
- The source PDF is then moved to `<source>.pdf.bkp`, so a re-run does not
  process it again.
- `--dry` does all of the above except the writes.

## CLI options

| Option | Description |
| --- | --- |
| `-v`, `--verbose` | Show more output, including the resolved options |
| `-d`, `--dry` | Dry run: print what would happen, write nothing |
| `-T`, `--list-types` | List the document types in your config |
| `-V`, `--version` | Show version |
| `-h`, `--help` | Show help |

## Troubleshooting

- **Nothing matches**: the PDF text may be image-only. `pdftotext` cannot read
  scans, and pdfh has no OCR step.
- **Everything is skipped as a multiple match**: your regexes are too generic;
  anchor them with surrounding text from the document.
- **Dates are wrong**: the regex is matching the first date in the text, which
  may be an issue or expiry date. Include the surrounding label.
