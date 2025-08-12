;; Tip Jar Contract
;; Allows users to send tips to a recipient and view total tips collected

;; Use a valid principal literal from devnet accounts
(define-constant recipient 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
(define-constant err-invalid-amount (err u100))

(define-data-var total-tips uint u0)

;; Function 1: Send a tip
(define-public (send-tip (amount uint))
  (begin
    (asserts! (> amount u0) err-invalid-amount)
    (try! (stx-transfer? amount tx-sender recipient))
    (var-set total-tips (+ (var-get total-tips) amount))
    (ok true)))

;; Function 2: Get total tips collected
(define-read-only (get-total-tips)
  (ok (var-get total-tips)))
