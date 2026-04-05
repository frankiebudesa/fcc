#lang racket
;; mini-c-compiler - A minimal one-pass C compiler in Racket
;; Copyright (C) 2026 Frankie Budesa
;;
;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License version 2
;; as published by the Free Software Foundation.
;;
;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
;; GNU General Public License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with this program; if not, see <https://www.gnu.org/licenses/old-licenses/gpl-2.0.html>.

#lang racket

(provide emit-line emit-header emit-footer)

;; Emit a single line of assembly
(define (emit-line out str)
  (displayln str out))

;; Emit program header for macOS ARM64
(define (emit-header out)
  (emit-line out ".global _main")
  (emit-line out ".align 2")
  (emit-line out "_main:")
)

;; Emit program footer (optional, but clean)
(define (emit-footer out)
  (emit-line out "ret")
)