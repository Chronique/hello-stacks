;; NYAWIT Token (NWT)
;; SIP-010 Fungible Token Standard

(impl-trait .sip-010-trait.sip-010-trait)

(define-fungible-token nyawit-token u1000000)

(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-token-owner (err u101))

;; SIP-010 Functions
(define-public (transfer (amount uint) (from principal) (to principal) (memo (optional (buff 34))))
  (begin
    (asserts! (is-eq from tx-sender) err-not-token-owner)
    (ft-transfer? nyawit-token amount from to)
  )
)

(define-read-only (get-name)
  (ok "Nyawit")
)

(define-read-only (get-symbol)
  (ok "NWT")
)

(define-read-only (get-decimals)
  (ok u6)
)

(define-read-only (get-balance (who principal))
  (ok (ft-get-balance nyawit-token who))
)

(define-read-only (get-total-supply)
  (ok (ft-get-supply nyawit-token))
)

(define-read-only (get-token-uri)
  (ok (some u"https://nyawit.io/token-metadata.json"))
)

;; Mint semua supply ke owner saat deploy
(ft-mint? nyawit-token u1000000 contract-owner)