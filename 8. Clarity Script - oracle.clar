(define-data-var admin principal tx-sender)
(define-data-var price uint 0)
(define-data-var last-updated uint 0)

(define-public (set-admin (new-admin principal))
  (begin
    (asserts! (is-eq tx-sender (var-get admin)) "Not admin")
    (var-set admin new-admin)
    (ok true)
  )
)

(define-public (set-price (new-price uint))
  (begin
    (asserts! (is-eq tx-sender (var-get admin)) "Not admin")
    (var-set price new-price)
    (var-set last-updated block-height)
    (ok true)
  )
)

(define-read-only (get-price)
  (ok { price: (var-get price), last-updated: (var-get last-updated) })
)
