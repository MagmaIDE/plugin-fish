# Pure-Janet JetBrains-style language intelligence for fish.

(def- fish-keywords ["function" "end" "if" "else" "for" "in" "while" "switch" "case" "set" "return" "break" "continue" "and" "or" "not" "begin" "source" "status"])
(def- fish-stdlib ["echo" "printf" "string" "math" "test" "count" "contains" "command" "builtin" "path"])
(def- fish-symbol-rules [["function " "function"] ["set -g " "variable"] ["set -gx " "constant"]])
(def- fish-import-prefixes ["source "])

(lang-intel/define "fish"
  {:keywords fish-keywords
    :completions (janet-intel/context-completions "fish" fish-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "fish" buf path text fish-symbol-rules fish-import-prefixes))
    :hover (janet-intel/hover-with-ast "fish")
    :inspections [(janet-intel/todo-inspection "fish")
                  (janet-intel/trailing-ws-inspection "fish")]
    :intentions [(janet-intel/flip-eq-intention "fish")
                 (janet-intel/doc-comment-intention "fish" "#")]})
