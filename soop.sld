(define-library (soop)
  (export <root> <root-interface> define-interface define-class
          ivars public private methods self implements init constructor predicate prefix)
  (import (scheme base))
  (cond-expand
    ((library (ocotillo classes)) (import (ocotillo classes)))
    (else (import (soop portable))))
  ;; Preserve Chez's auxiliary exports. Both expanders parse clause names
  ;; in context and introduce a receiver binding for self.
  (begin
    (define-syntax ivars (syntax-rules ()))
    (define-syntax public (syntax-rules ()))
    (define-syntax private (syntax-rules ()))
    (define-syntax methods (syntax-rules ()))
    (define-syntax self (syntax-rules ()))
    (define-syntax implements (syntax-rules ()))
    (define-syntax init (syntax-rules ()))
    (define-syntax constructor (syntax-rules ()))
    (define-syntax predicate (syntax-rules ()))
    (define-syntax prefix (syntax-rules ()))))
