;; Counter Contract
(define-data-var counter uint u0)

(define-public (increment)
  (ok (var-set counter (+ (var-get counter) u1)))
)

(define-public (decrement)
  (ok (var-set counter (- (var-get counter) u1)))
)

(define-read-only (get-counter)
  (ok (var-get counter))
)