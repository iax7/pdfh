#!/usr/bin/env bash
# Builds a throwaway demo for docs/demo.tape: three PDFs, a companion XML and a
# pdfh config. Regenerate the GIF with: vhs docs/demo.tape
set -euo pipefail

demo="${1:-/tmp/pdfh-demo}"
rm -rf "$demo"
mkdir -p "$demo/incoming" "$demo/PDFs"

pdf() { # pdf <out.pdf> <line>...
  local out="$1" y=720
  shift
  {
    echo "%!PS"
    echo "/Helvetica findfont 12 scalefont setfont"
    for line in "$@"; do
      printf '72 %s moveto (%s) show\n' "$y" "$line"
      y=$((y - 18))
    done
    echo "showpage"
  } | ps2pdf - "$out"
}

pdf "$demo/incoming/extracto_072025.pdf" "Account ID: 12334-ABC" "Statement 01/07/2025"
pdf "$demo/incoming/recibo_062025.pdf" "Payslip 062025 - pay period"
pdf "$demo/incoming/modelo303.pdf" "Tax form 01/04/2025"
echo "<statement/>" > "$demo/incoming/extracto_072025.xml"

cat > "$demo/pdfh.yml" <<YAML
---
lookup_dirs:
  - $demo/incoming
destination_base_path: $demo/PDFs
document_types:
  - name: My Bank
    re_id: 'Account ID: 12334-\w{3}'
    re_date: '(?<d>\d{2})/(?<m>\d{2})/(?<y>\d{4})'
    store_path: "{year}/bank_docs"
    name_template: '{period} {name}'
  - name: Salary
    re_id: 'Payslip'
    re_date: '(?<m>\d{2})(?<y>\d{4}) -'
    store_path: "{year}/salary"
    name_template: '{period} {name}'
  - name: Taxes
    re_id: 'Tax form'
    re_date: '(?<d>\d{2})/(?<m>\d{2})/(?<y>\d{4})'
    store_path: "{year}/{quarter}/taxes"
    name_template: '{quarter} {name}'
YAML

echo "demo ready: $demo"
