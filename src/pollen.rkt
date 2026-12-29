#lang racket/base
(require pollen/decode txexpr)
(provide root)

;; Split blank-line-separated runs of text into separate <p> tags.
(define (root . elements)
  (decode (txexpr 'root empty elements)
          #:txexpr-elements-proc decode-paragraphs))

(module setup racket/base
  (require racket/path)
  (provide (all-defined-out))

  (define command-char #\~)

  ;; Keep template files out of published output - they're a build
  ;; input, not a page.
  (define (omitted-path? path)
    (regexp-match? #rx"^template\\." (path->string (file-name-from-path path)))))
