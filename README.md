# Chez SOOP

Import `(soop)` in Chez Scheme or an R7RS implementation with the macro
libraries described below. Define a method once in an interface to share
its dispatch procedure across unrelated classes. Public fields get
class-specific accessors by default.

```scheme
(import (scheme base) (soop))

(define-interface <speaker> (speak ()))

(define-class (person age) (<root>)
  (implements <speaker>)
  (ivars (public age age))
  (methods (speak () "Hello!")))

(define-class (dog age) (<root>)
  (implements <speaker>)
  (ivars (public age age))
  (methods (speak () "Woof!")))

(define julian (make-person 39))
(define fido (make-dog 7))

(person-age julian)              ; 39
(dog-age fido)                   ; 7
(map speak (list julian fido))   ; ("Hello!" "Woof!")
```

## Choosing an implementation

- Chez uses the existing R6RS `soop.sls` packaged for [Akku](https://akkuscm.org/).
  Replace the import above with `(import (rnrs) (soop))`.
- On Ocotillo 0.13.1, `soop.sld` re-exports the class and interface
  syntax from `(ocotillo classes)`. Instances use the Python runtime.
  Import reflection helpers separately from `(ocotillo classes)`.
- When that library is unavailable, `soop.sld` selects the standalone
  Scheme implementation in `soop/`. Keep that directory next to `soop.sld`.
  It requires SRFI 211 syntax-case and identifier-syntax, SRFI 213
  identifier properties, and a reader that accepts syntax quotation.
  Hosts with separate expansion phases may need extra expansion imports.
  The R7RS fallback has been tested on Ocotillo only.

For common code, use the generated constructor (e.g. `make-person`).
Both R7RS backends also accept class identifiers as expressions and
create a fresh class on each evaluation, even for empty classes.
Chez rejects class names in expression position and can reuse empty
classes. Avoid relying on backend-specific extensions such as Python
parents or computed superclasses in shared code.

## Tests

From the checkout root, run the checks for your implementation.

```sh
scheme --libdirs . --script tests/chez.ss
ocotillo --library-path . tests/r7rs.scm
ocotillo --library-path . tests/portable.scm
ocotillo --library-path . tests/native.scm
```

The first three run the same dispatch, inheritance, mutation, and error
checks. The third selects the Scheme implementation directly. The last
checks that Python's `len` calls a Scheme override on a Python subclass.

## Origins

The R6RS library is a repackaging of [Chez SOOP](https://github.com/cisco/ChezScheme/blob/master/mats/oop.ss)
by Oscar Waddell and R. Kent Dybvig, under Apache-2.0.
See also the [upstream tests](https://github.com/cisco/ChezScheme/blob/master/mats/oop.ms).
The R7RS port uses Julián Herrera's standalone Scheme classes implementation,
adapted from [Ocotillo](https://github.com/vidjuheffex/ocotillo/tree/93d4d54)
under the [MIT license](soop/LICENSE).
