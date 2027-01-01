<div align="center">

<img src="dev/icon.svg" alt="" width="128">

# Marrow

**Open a folder. Read your Markdown. Diagrams included.**

A fast, private Markdown reader for the Mac, with no browser inside.

[![Test](https://github.com/misbahulard/marrow/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/misbahulard/marrow/actions/workflows/test.yml)

[Download](https://github.com/misbahulard/marrow/releases/latest) · [Features](#features) · [Why Blood](#why-it-is-written-in-blood) · [Contribute](#contribute)

<img src="dev/screenshots/reader.png" alt="Marrow showing a folder on the left and a formatted Markdown page on the right" width="820">

</div>

Your notes, docs and READMEs are Markdown files, but reading them often means opening a code editor, pushing to GitHub or starting a browser-based app. Marrow just opens them. Point it at a folder, click a file, and read it properly formatted, with its tables, code, pictures and Mermaid diagrams in place.

## What it is good for

- **Reading a project's docs** without opening an editor or pushing anything.
- **Browsing a notes folder**, following links from file to file with back and forward.
- **Previewing while you write.** Keep your own editor; Marrow reloads the page when you save.
- **Reviewing diagrams.** Mermaid blocks appear as real diagrams. Click one to fill the window.
- **Reading AI-written plans and reports**, which often arrive as long Markdown files full of tables and diagrams.

## Features

**A file explorer.** Browse the folder tree, or press <kbd>⌘P</kbd> and type part of a name to jump to a file.

**Diagrams drawn in the page.** Flowchart, sequence, state, class, pie, entity-relationship, mind map, timeline and Gantt.

<img src="dev/screenshots/diagrams.png" alt="Flowchart, sequence and state diagrams in dark mode" width="720">

**Search that sees everything.** <kbd>⇧⌘F</kbd> searches the text of every file in the folder and takes you to the exact match. <kbd>⌘F</kbd> finds text in the open page, even inside diagrams.

<img src="dev/screenshots/find.png" alt="Matches from every file in the sidebar, and highlighted in a timeline and a Gantt chart" width="720">

**An outline of the page.** See its headings in the sidebar, follow where you are, and click one to go there.

**It remembers your place.** Marrow opens where you left off: the same folder, file and spot on the page. Recent folders wait on the start screen.

**And the rest of what you expect:**

- GitHub-style Markdown: tables, task lists, alerts, front matter and highlighted code with a copy button
- Pictures from disk: PNG, JPEG, WebP, SVG, HEIC, TIFF, BMP and GIF (first frame)
- Light and dark, chosen by you or following your Mac, and adjustable text size
- Source files open too, with highlighting

## Why you might like it

- **Small.** The whole app is about 4.5 MB.
- **Quiet.** It uses almost no processor time while you read.
- **Private.** Marrow has no networking code, account or tracking. What it remembers stays in one small file on your Mac. It does not even download pictures a page links to. Web links open in your browser, and only when you click them.
- **Native.** Text is drawn with Apple's CoreText and the window with Metal. There is no Electron and no web view.
- **Read-only.** It never changes your documents.

## Why it is written in Blood

[Blood](https://github.com/anomalyco/blood) is a new general-purpose language that compiles to native code. Marrow is also a real, complete app to learn it from. The language gives Marrow:

- **One small native app.** The parser, layout, diagrams and interface compile into a single program that needs only what macOS already has.
- **Memory safety without a garbage collector.** Ownership is checked while compiling, so no collector runs in the background as you scroll.
- **Honest functions.** A Blood function must declare what it touches, such as `needs { std.sys.Fs }` for files. Marrow's Markdown parser declares nothing, so the compiler guarantees it cannot read your disk.
- **Tests without a window.** Tests click, scroll and type through the app's real drawing code with no window open, and replace the disk with one in memory.
- **Batteries included.** The interface, Markdown, Mermaid, image and syntax libraries come with Blood, and each is pinned by its hash.

> [!NOTE]
> Blood is early pre-alpha, and so is Marrow. Expect rough edges and breaking changes.

## Get started

Marrow runs on Macs with Apple Silicon and macOS 15 or newer.

1. Download **Marrow.zip** from the [latest release](https://github.com/misbahulard/marrow/releases/latest) and open it.
2. Move **Marrow** to your Applications folder and open it.
3. macOS blocks it the first time, because the app is not notarized by Apple. Go to **System Settings → Privacy & Security** and click **Open Anyway**.

Then open any folder with Markdown in it.

### Build it yourself

You need the Xcode Command Line Tools (`xcode-select --install`) and [Blood](https://github.com/anomalyco/blood#get-started) 0.0.28.

```sh
git clone https://github.com/misbahulard/marrow.git
cd marrow
./build.sh install
```

That builds Marrow, copies it to `/Applications` and opens it. Choose the `sample` folder and open `Tour.md` to see everything it can draw.

| Command | Does |
|---|---|
| `./build.sh` | Builds `build/Marrow.app` |
| `./build.sh open` | Builds and opens it |
| `./build.sh install` | Builds, copies it to `/Applications` and opens it |
| `./build.sh zip` | Builds and packs `build/Marrow.zip` for another Mac |

## Keys

| Key | Does |
|---|---|
| ⌘O | Open a folder or file |
| ⌘P | Search file names; ↑ ↓ and Enter pick one |
| ⇧⌘F | Search the text of every file; ↑ ↓ and Enter pick a match |
| ⌘F | Find text in the open page |
| Enter ⇧Enter, ⌘G ⇧⌘G | Next and previous match |
| ⌘1 ⌘2 ⌘3 | Files, outline, search |
| ⌘B | Show or hide the sidebar |
| ⌘+ ⌘− ⌘0 | Text size |
| ⌘[ ⌘] | Back and forward |
| ⌘R | Reload |
| Space, arrows, Page Up/Down, Home, End | Scroll |
| Esc | Close a diagram or the find bar, clear the file search |

## Contribute

Ideas, bug reports and code are all welcome, and you do not need to know Blood yet. These would make a real difference:

- Select and copy text from the page
- Open a file in Marrow from Finder
- More Mermaid kinds, such as git graphs, user journeys and Sankey (today they show their source)
- Ignore case for letters beyond A to Z when searching

[CONTRIBUTING.md](CONTRIBUTING.md) explains how the code is laid out and how to test a change.

## License

[MIT](LICENSE). Use it, change it and share it, at work or at home. The app includes code from Blood and others; their notices are in [`dev/licenses`](dev/licenses).
