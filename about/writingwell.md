[WritingWell](https://github.com/LispMachineLab/lispm-writtingwell) is an offline, zero-LLM
English writing studio for Org, Markdown, and LaTeX inside Emacs.  Backed by the native
`writingwell-core` Rust dynamic module (Harper spellchecking and lexical unification grammar,
embedded 63k-lemma Princeton WordNet synonyms, and Scryer Prolog paragraph flow analysis), it
checks your prose in milliseconds with zero cloud uploads.

## Using it

`M-x lispm-writtingwell` opens the two-column studio:

- **Left column**: your Org, Markdown, or LaTeX editor on top (auto-detected as you type), with a
  compact Inspector pane below.
- **Right column**: switches between **Live Preview** and **Document Review** (`C-c w v`, or click
  `[Preview]` / `[Review]` in the header).

Inline highlights mark issues directly in your buffer:

- **Red**: spelling errors. Click to apply a correction, read its WordNet definition, or press
  **Ignore All** to persist the word across sessions.
- **Yellow**: grammar, agreement, and punctuation suggestions.
- **Blue**: paragraph flow and coherence gaps (contradictions, topic shifts, dangling references).
- **Any unmarked word**: click or press `C-c w i` to browse context-aware WordNet synonyms.

## Document Review

Switch the right pane to **Review** (`C-c w v`) to view:

- Overall score and interactive **CEFR** proficiency badge (`A1` through `C2`, hover or click to
  expand the level guide).
- A five-dimension SVG **radar chart** (`Vocabulary`, `Grammar`, `Style`, `Flow`, `Human`), with a
  bar-chart fallback in terminal Emacs.
- A clickable **Suggestions** list that jumps straight to each issue in the editor.

## Keybindings

- `C-c w i` / click: inspect the issue or word at point
- `C-c w v`: toggle right pane between Preview and Review
- `C-c w a`: analyze the full buffer
- `C-c w m`: switch format (`auto`, `org`, `markdown`, `latex`)
- `C-c w r`: refresh live preview
- `C-c w q`: quit the WritingWell session
