#lang racket/base
(require pollen/decode txexpr)
(provide root)

;; Split blank-line-separated runs of text into separate <p> tags.
;; A single newline is left as plain whitespace (so manual line-wrapping
;; while editing has no effect on output); use ~br{} for a real line break.
(define (root . elements)
  (decode (txexpr 'root empty elements)
          #:txexpr-elements-proc
          (λ (es) (decode-paragraphs es #:linebreak-proc (λ (xs) xs)))))

(module setup racket/base
  (require racket/path)
  (provide (all-defined-out))

  (define command-char #\~)

  ;; Keep template files out of published output - they're a build
  ;; input, not a page.
  (define (omitted-path? path)
    (regexp-match? #rx"^template\\." (path->string (file-name-from-path path)))))
