# Markdown language plugin — IntelliJ-style bundle.
#
# One plugin owns everything about markdown: highlighting, completion,
# major mode.
(plugin/define
  {:name "markdown"
   :version "0.1.0"
   :description "Markdown language support — syntax highlighting"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-markdown"
   :entry "main.janet"
   :languages ["markdown"]
   :extensions {"markdown" ["md" "markdown"]}
   :capabilities [:editor-access]})
