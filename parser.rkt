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

(require "codegen.rkt" "lexer.rkt")

;; Global parser state
(define tokens '())
(define pos 0)

;; Get current token
(define (current)
  (list-ref tokens pos))

;; Move to next token
(define (advance)
  (set! pos (+ pos 1)))

;; Ensure current tokens matches expected type
(define (expect type)
  (unless (eq? (token-type (current)) type)
    (error "Unexpected token" (current)))
  (advance))

;; Parse: return <number>;
;; Immediately emits assembly
(define (parse-return out)
  (expect 'RETURN)

  ;; Extract numeric value
  (define val (token-value (current)))
  (expect 'NUMBER)

  (expect 'SEMICOLON)

  ;; Emit assembly: move value into return register
  ;; ARM64: move immediate into w0
  (emit-line out (format "    mov w0, #~a" val))
)

;; Parse full function: int main() { ... }
(define (parse-function out)
  (expect 'INT)
  (expect 'MAIN)
  (expect 'LPAREN)
  (expect 'RPAREN)
  (expect 'LBRACE)

  (emit-header out)

  ;; Parse body
  (parse-return out)

  (emit-footer out)

  (expect 'RBRACE))

(define (parse-and-generate toks output-path)
  (set! tokens toks)
  (set! pos 0)

  (call-with-output-file output-path
    (lamda (out)
           (parse-function out)
           #:exists 'replace)



























