# Pure-Janet JetBrains-style language intelligence for markdown.

(def- markdown-keywords ["# " "## " "### " "- [ ] " "- [x] " "```" "> "])
(def- markdown-stdlib ["```janet" "```rust" "```typescript" "```python" "```bash"])
(def- markdown-symbol-rules [["# " "module"] ["## " "module"] ["### " "module"]])
(def- markdown-import-prefixes [])

(lang-intel/define "markdown"
  {:keywords markdown-keywords
    :completions (janet-intel/context-completions "markdown" markdown-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "markdown" buf path text markdown-symbol-rules markdown-import-prefixes))
    :hover (janet-intel/hover-with-ast "markdown")
    :inspections [(janet-intel/todo-inspection "markdown")
                  (janet-intel/trailing-ws-inspection "markdown")]
    :intentions [(janet-intel/flip-eq-intention "markdown")
                 (janet-intel/doc-comment-intention "markdown" "<!--")]})
