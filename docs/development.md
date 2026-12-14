# Development

Ruby 4.0 is pinned in `mise.toml`; the gemspec accepts >= 3.2.

```bash
mise install
bundle install
mise run check      # rubocop + rspec
```

Or with the plain tools:

```bash
bundle exec rubocop
bundle exec rspec
bundle exec rspec spec/pdfh/models/document_spec.rb:42   # one example
bin/console                                              # irb with pdfh loaded
```

CI runs RuboCop only. RSpec is not part of it, so run `mise run test` locally
before pushing.

## Release

```bash
rake install                 # local build
rake bump                    # version bump (tiny by default; also minor|major)
rake release                 # tag, push, upload to rubygems.org
```

`mise run release` and `just release` wrap the same steps.

## Commit messages

[Conventional Commits](https://conventionalcommits.org), enforced by a
`commit-msg` hook in `.pre-commit-config.yaml`.

```bash
npm install -g @commitlint/cli @commitlint/config-conventional
commitlint --from origin --to @
```

`mise run pre` runs the whole hook set (`gitleaks`, `codespell`, RuboCop), and
either of those can block a commit on its own.

## The README demo

The GIF in the README is recorded, not hand-written:

```bash
vhs docs/demo.tape
```

`docs/demo.tape` hides a setup step that runs `docs/demo/setup.sh`, which builds
three throwaway PDFs plus a config in `/tmp/pdfh-demo` and exposes the local
build as `pdfh`. Recording needs `vhs`, `ttyd` and `ffmpeg`, and a font with the
Nerd Font `U+F00C` glyph (`JetBrainsMono Nerd Font Mono` here) or the check marks
render as boxes.
