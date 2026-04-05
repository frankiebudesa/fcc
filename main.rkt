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

;; Import lexer and parser modules
(require "lexer.rkt" "parser.rkt")

;; Compile a C file into assembly output
(define (compile-file input-path output-path)
  ;; Read entire source file as a string
  (define src (file->string input-path))

  ;; Convert source code into tokens
  (define tokens (tokenize src))

  ;; Parse tokens and generate assembly
  (parse-and-generate tokens out-path))

;; Run when executed directly
(module+ main
  (compile-file "tests/basic.c" "out/output.s"))