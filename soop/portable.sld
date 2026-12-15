(define-library (soop portable)
  (export define-class <root> define-interface <root-interface>
          class? class-name object-class is-a? subclass?)
  (import (scheme base) (srfi 213) (srfi 211 syntax-case) (srfi 211 identifier-syntax))
  (begin
    (define (fail who message . args) (apply error message who args))
    (define-record-type class-desc
      (make-desc name parent arity fields init methods) class?
      (name class-name) (parent parent-of) (arity arity-of) (fields builder)
      (init initializer) (methods methods-of))
    (define-record-type instance
      (make-inst cls slots) instance?
      (cls object-class) (slots slots-of set-slots!)))
  (include "runtime.scm" "syntax.scm"))
