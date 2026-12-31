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
| `tree/` | The file explorer's model and search |
| `app/` | State, drawing, and work on disk |
| `dev/` | App icon, screenshots, and a tool that renders the window to a PNG |

`app/state.blood` decides what each click and key does, and touches no files. Work that needs the disk or macOS is queued there and done in `app/work.blood`.

## Check how it looks

Render the window to a picture without opening it:

```sh
blood run marrow.shot.main -- sample/Tour.md out.png find=draw scroll=1500
```

The sidebar comes out dark even with `light`; the real window is correct.

## Before you open a pull request

- `blood check` and `blood test` pass.
- New behaviour has a test beside it, in the matching `*_tests.blood` file.
- A change to how things look comes with a screenshot.
- If you add something Marrow can draw, add it to `sample/Tour.md`.

By contributing, you agree that your work is released under the [MIT License](LICENSE).
