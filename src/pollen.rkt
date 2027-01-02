#lang racket/base
(require pollen/decode pollen/core pollen/setup txexpr racket/path)
(provide root page-list)

;; Split blank-line-separated runs of text into separate <p> tags.
;; A single newline is left as plain whitespace (so manual line-wrapping
;; while editing has no effect on output); use ~br{} for a real line break.
(define (root . elements)
  (decode (txexpr 'root empty elements)
          #:txexpr-elements-proc
          (λ (es) (decode-paragraphs es #:linebreak-proc (λ (xs) xs)))))

(define (txexpr->text tx)
  (cond [(string? tx) tx]
        [(txexpr? tx) (apply string-append (map txexpr->text (get-elements tx)))]
        [else ""]))

;; Link to every other page in the project, newest first, titled from
;; each page's ~h1{}. For use on the homepage, so new posts show up there
;; without editing index.html.pm.
(define (page-list)
  (define root-dir (current-project-root))
  (define (page-source? p)
    (define s (path->string p))
    (and (regexp-match? #rx"\\.html\\.pm$" s)
         (not (equal? s "index.html.pm"))))
  (define pages
    (sort (filter page-source? (directory-list root-dir))
          >
          #:key (λ (p) (file-or-directory-modify-seconds (build-path root-dir p)))))
  (define (page->item p)
    (define doc (get-doc (build-path root-dir p)))
    (define h1 (findf-txexpr doc (λ (x) (and (txexpr? x) (eq? (get-tag x) 'h1)))))
    (define title (if h1 (txexpr->text h1) (path->string p)))
    (define href (regexp-replace #rx"\\.pm$" (path->string p) ""))
    `(li (a ((href ,(string-append "/" href))) ,title)))
  `(ul ,@(map page->item pages)))

(module setup racket/base
  (require racket/path)
  (provide (all-defined-out))

  (define command-char #\~)

  ;; Keep template files out of published output - they're a build
  ;; input, not a page.
  (define (omitted-path? path)
    (regexp-match? #rx"^template\\." (path->string (file-name-from-path path)))))
