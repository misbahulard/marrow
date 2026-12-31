# A tour of Marrow

Everything on this page is drawn **natively**: no web view, no HTML engine. Text can be *italic*, ***both***, ~~struck~~, `inline code`, or a [link to another file](guides/links.md).

> [!TIP]
> Click a diagram to enlarge it. Press <kbd>Esc</kbd> to come back.

## Lists

1. Open a folder
2. Pick a file
   - nested items
   - with **bold** words
3. Read

- [x] Tables, lists and quotes
- [x] Diagrams
- [ ] World peace

## Code

```rust
/// Adds two numbers.
fn add(a: i32, b: i32) -> i32 {
    let sum = a + b; // no surprises
    println!("sum = {sum}");
    sum
}
```

## Table

| Feature | Native | Notes |
|:--------|:------:|------:|
| Text | yes | CoreText and Metal |
| Diagrams | yes | Flowcharts, sequences, states, classes, pies |
| Pictures | yes | PNG, JPEG, GIF, WebP, SVG |

## Pictures

![Pipeline as SVG](images/pipeline.svg)

![Pipeline as PNG](images/pipeline.png)

## Diagrams

```mermaid
flowchart LR
    A[Open folder] --> B{Markdown?}
    B -->|yes| C[Parse]
    B -->|no| D[Highlight as code]
    C --> E[Lay out]
    D --> E
    E --> F((Draw))
```

```mermaid
sequenceDiagram
    participant U as You
    participant M as Marrow
    participant D as Disk
    U->>M: Click a file
    M->>D: Read it
    D-->>M: Bytes
    Note over M: Parse and lay out
    M-->>U: The page
```

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Loading: open
    Loading --> Reading: parsed
    Reading --> Loading: file changed
    Reading --> [*]
```

```mermaid
classDiagram
    class Doc {
        +Vec blocks
        +Vec links
    }
    class Page {
        +Vec rows
        +height() f32
    }
    Doc --> Page : layout
```

```mermaid
pie title Where the time goes
    "Reading" : 70
    "Scrolling" : 25
    "Waiting" : 5
```

```mermaid
erDiagram
    FOLDER ||--o{ FILE : contains
    FILE ||--|| PAGE : becomes
    FILE {
        string path PK
        int size
    }
```

```mermaid
mindmap
  root((Marrow))
    Explorer
      Tree
      Search
    Reader
      Text
      Tables
      Diagrams
```

```mermaid
timeline
    title How Markdown grew
    2004 : Markdown is published
    2014 : CommonMark : GitHub renders task lists
    2022 : GitHub draws Mermaid diagrams
```

```mermaid
gantt
    title Building a reader
    dateFormat YYYY-MM-DD
    section Page
    Parser      :done, a1, 2026-01-05, 6d
    Layout      :active, a2, after a1, 8d
    section Window
    Explorer    :b1, 2026-01-08, 5d
    Drawing     :crit, after a2, 6d
    Release     :milestone, 2026-01-26, 0d
```

---

> A plain quote,
> over two lines.
