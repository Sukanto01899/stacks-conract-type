(define-data-var admin principal tx-sender)
(define-map members principal bool)

(define-public (set-admin (new-admin principal))
  (begin
    (asserts! (is-eq tx-sender (var-get admin)) "Not admin")
    (var-set admin new-admin)
    (ok true)
  )
)

(define-public (add-member (member principal))
  (begin
    (asserts! (is-eq tx-sender (var-get admin)) "Not admin")
    (map-set members member true)
    (ok true)
  )
)

(define-public (remove-member (member principal))
  (begin
    (asserts! (is-eq tx-sender (var-get admin)) "Not admin")
    (map-delete members member)
    (ok true)
  )
)

(define-read-only (is-member (member principal))
  (ok (default-to false (map-get? members member)))
)
