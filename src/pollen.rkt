#lang racket/base

(module setup racket/base
  (require racket/path)
  (provide (all-defined-out))

  (define command-char #\~)

  ;; Keep template files out of published output - they're a build
  ;; input, not a page.
  (define (omitted-path? path)
    (regexp-match? #rx"^template\\." (path->string (file-name-from-path path)))))
