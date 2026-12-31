# Contributing to Marrow

Thank you for helping. For a small fix, open a pull request. For a larger change, open an issue first so we can agree on the approach.

## Set up

Install the Xcode Command Line Tools and [Blood](https://github.com/anomalyco/blood#get-started) 0.0.28, then:

```sh
blood run -- sample/Tour.md   # run from source
blood check                   # types and ownership
blood test                    # every test
```

New to Blood? `blood guide` covers the syntax, and `blood guide std` the standard library.

## Where things are

| Folder | Holds |
|---|---|
| `doc/` | Markdown to a flat list of blocks |
| `diagram/` | Mermaid source to a drawable scene |
| `page/` | Line breaking, layout, and finding text |
| `tree/` | The file explorer's model and file name search |
| `search/` | Finding text inside files |
| `app/` | State, drawing, and work on disk |
| `dev/` | App icon, screenshots, license notices, and a tool that renders the window to a PNG |

`app/state.blood` decides what each click and key does, and touches no files. Work that needs the disk or macOS is queued there and done in `app/work.blood`. `app/memory.blood` keeps what Marrow remembers between launches, in `~/Library/Application Support/Marrow/state.json`.

## Check how it looks

Render the window to a picture without opening it:

```sh
blood run marrow.shot.main -- sample/Tour.md out.png find=draw scroll=1500
```

The sidebar comes out dark even with `light`; the real window is correct.

## Before you open a pull request

- `blood check` and `blood test` pass. GitHub runs both on every pull request, and builds the app.
- New behaviour has a test beside it, in the matching `*_tests.blood` file.
- A change to how things look comes with a screenshot.
- If you add something Marrow can draw, add it to `sample/Tour.md`.

## Release a version (maintainers)

1. Set `version` in `package.blood` and merge it.
2. Tag that commit and push the tag: `git tag v0.2.0 && git push origin v0.2.0`.
3. GitHub tests and builds it, and drafts a release with `Marrow.zip`. Try the download, then publish the draft.

When you move to a new Blood version, change `toolchain` in `package.blood`, the action version in `.github/workflows`, and the copies in `dev/licenses`.

By contributing, you agree that your work is released under the [MIT License](LICENSE).
