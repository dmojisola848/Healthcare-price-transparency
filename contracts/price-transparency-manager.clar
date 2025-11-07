;; title: price-transparency-manager
;; version: 1.0.0
;; summary: Healthcare price transparency platform
;; description: Aggregate procedure pricing, compare provider costs, display insurance coverage,
;;              enable cost estimates, and promote informed choices for medical services

;; Error constants
(define-constant ERR-NOT-AUTHORIZED (err u300))
(define-constant ERR-PROVIDER-NOT-FOUND (err u301))
(define-constant ERR-PROCEDURE-NOT-FOUND (err u302))
(define-constant ERR-PRICE-NOT-FOUND (err u303))
(define-constant ERR-INVALID-PRICE (err u304))
(define-constant ERR-INVALID-PARAMETERS (err u305))
(define-constant ERR-ALREADY-EXISTS (err u306))
(define-constant ERR-COVERAGE-NOT-FOUND (err u307))

;; Data variables
(define-data-var contract-owner principal tx-sender)
(define-data-var provider-counter uint u0)
(define-data-var procedure-counter uint u0)
(define-data-var price-entry-counter uint u0)

;; Healthcare providers
(define-map providers
  { provider-id: uint }
  {
    name: (string-ascii 200),
    provider-type: (string-ascii 50),
    location: (string-ascii 200),
    is-verified: bool,
    registered-at: uint
  }
)

;; Medical procedures
(define-map procedures
  { procedure-id: uint }
  {
    code: (string-ascii 20),
    name: (string-ascii 200),
    category: (string-ascii 100),
    description: (string-ascii 500)
  }
)

;; Procedure code to ID mapping
(define-map procedure-code-lookup
  { code: (string-ascii 20) }
  { procedure-id: uint }
)

;; Provider pricing for procedures
(define-map provider-pricing
  { provider-id: uint, procedure-id: uint }
  {
    base-price: uint,
    cash-price: uint,
    updated-at: uint,
    price-entry-id: uint
  }
)

;; Insurance coverage data
(define-map insurance-coverage
  { insurance-plan: (string-ascii 100), procedure-id: uint }
  {
    coverage-percentage: uint,
    copay-amount: uint,
    deductible-applies: bool
  }
)

;; Price history tracking
(define-map price-history
  { price-entry-id: uint }
  {
    provider-id: uint,
    procedure-id: uint,
    price: uint,
    recorded-at: uint
  }
)

;; Authorized data submitters
(define-map authorized-submitters
  { submitter: principal }
  { is-authorized: bool }
)

;; Register healthcare provider
(define-public (register-provider
  (name (string-ascii 200))
  (provider-type (string-ascii 50))
  (location (string-ascii 200)))
  (let
    (
      (provider-id (+ (var-get provider-counter) u1))
    )
    ;; Only authorized submitters can register providers
    (asserts! (is-authorized-submitter tx-sender) ERR-NOT-AUTHORIZED)
    
    ;; Validate parameters
    (asserts! (> (len name) u0) ERR-INVALID-PARAMETERS)
    
    ;; Register provider
    (map-set providers
      { provider-id: provider-id }
      {
        name: name,
        provider-type: provider-type,
        location: location,
        is-verified: false,
        registered-at: stacks-block-height
      }
    )
    
    ;; Update counter
    (var-set provider-counter provider-id)
    
    (ok provider-id)
  )
)

;; Register medical procedure
(define-public (register-procedure
  (code (string-ascii 20))
  (name (string-ascii 200))
  (category (string-ascii 100))
  (description (string-ascii 500)))
  (let
    (
      (procedure-id (+ (var-get procedure-counter) u1))
    )
    ;; Only authorized submitters can register procedures
    (asserts! (is-authorized-submitter tx-sender) ERR-NOT-AUTHORIZED)
    
    ;; Validate parameters
    (asserts! (> (len code) u0) ERR-INVALID-PARAMETERS)
    (asserts! (> (len name) u0) ERR-INVALID-PARAMETERS)
    
    ;; Check if code already exists
    (asserts! (is-none (map-get? procedure-code-lookup { code: code })) ERR-ALREADY-EXISTS)
    
    ;; Register procedure
    (map-set procedures
      { procedure-id: procedure-id }
      {
        code: code,
        name: name,
        category: category,
        description: description
      }
    )
    
    ;; Add code lookup
    (map-set procedure-code-lookup
      { code: code }
      { procedure-id: procedure-id }
    )
    
    ;; Update counter
    (var-set procedure-counter procedure-id)
    
    (ok procedure-id)
  )
)

;; Add procedure pricing
(define-public (add-procedure-price
  (provider-id uint)
  (procedure-id uint)
  (base-price uint)
  (cash-price uint))
  (let
    (
      (provider (unwrap! (map-get? providers { provider-id: provider-id }) ERR-PROVIDER-NOT-FOUND))
      (procedure (unwrap! (map-get? procedures { procedure-id: procedure-id }) ERR-PROCEDURE-NOT-FOUND))
      (price-entry-id (+ (var-get price-entry-counter) u1))
    )
    ;; Only authorized submitters can add pricing
    (asserts! (is-authorized-submitter tx-sender) ERR-NOT-AUTHORIZED)
    
    ;; Validate prices
    (asserts! (> base-price u0) ERR-INVALID-PRICE)
    (asserts! (> cash-price u0) ERR-INVALID-PRICE)
    
    ;; Add pricing
    (map-set provider-pricing
      { provider-id: provider-id, procedure-id: procedure-id }
      {
        base-price: base-price,
        cash-price: cash-price,
        updated-at: stacks-block-height,
        price-entry-id: price-entry-id
      }
    )
    
    ;; Record in price history
    (map-set price-history
      { price-entry-id: price-entry-id }
      {
        provider-id: provider-id,
        procedure-id: procedure-id,
        price: base-price,
        recorded-at: stacks-block-height
      }
    )
    
    ;; Update counter
    (var-set price-entry-counter price-entry-id)
    
    (ok price-entry-id)
  )
)

;; Set insurance coverage
(define-public (set-insurance-coverage
  (insurance-plan (string-ascii 100))
  (procedure-id uint)
  (coverage-percentage uint)
  (copay-amount uint)
  (deductible-applies bool))
  (let
    (
      (procedure (unwrap! (map-get? procedures { procedure-id: procedure-id }) ERR-PROCEDURE-NOT-FOUND))
    )
    ;; Only authorized submitters can set coverage
    (asserts! (is-authorized-submitter tx-sender) ERR-NOT-AUTHORIZED)
    
    ;; Validate coverage percentage
    (asserts! (<= coverage-percentage u100) ERR-INVALID-PARAMETERS)
    
    ;; Set coverage
    (map-set insurance-coverage
      { insurance-plan: insurance-plan, procedure-id: procedure-id }
      {
        coverage-percentage: coverage-percentage,
        copay-amount: copay-amount,
        deductible-applies: deductible-applies
      }
    )
    
    (ok true)
  )
)

;; Calculate patient cost estimate
(define-public (calculate-patient-cost
  (provider-id uint)
  (procedure-id uint)
  (insurance-plan (string-ascii 100))
  (deductible-remaining uint))
  (let
    (
      (pricing (unwrap! (map-get? provider-pricing { provider-id: provider-id, procedure-id: procedure-id }) ERR-PRICE-NOT-FOUND))
      (coverage (default-to 
        { coverage-percentage: u0, copay-amount: u0, deductible-applies: false }
        (map-get? insurance-coverage { insurance-plan: insurance-plan, procedure-id: procedure-id })))
      (base-price (get base-price pricing))
      (insurance-pays (/ (* base-price (get coverage-percentage coverage)) u100))
      (patient-before-deductible (- base-price insurance-pays))
      (deductible-portion (if (get deductible-applies coverage)
                             (if (> deductible-remaining patient-before-deductible)
                                patient-before-deductible
                                deductible-remaining)
                             u0))
      (patient-responsibility (+ (- patient-before-deductible deductible-portion) (get copay-amount coverage)))
    )
    (ok {
      base-price: base-price,
      insurance-pays: insurance-pays,
      patient-pays: patient-responsibility,
      deductible-applied: deductible-portion
    })
  )
)

;; Add authorized submitter
(define-public (add-authorized-submitter (submitter principal))
  (begin
    ;; Only contract owner can add submitters
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR-NOT-AUTHORIZED)
    
    (map-set authorized-submitters
      { submitter: submitter }
      { is-authorized: true }
    )
    
    (ok true)
  )
)

;; Read-only functions

;; Get provider details
(define-read-only (get-provider (provider-id uint))
  (map-get? providers { provider-id: provider-id })
)

;; Get procedure details
(define-read-only (get-procedure (procedure-id uint))
  (map-get? procedures { procedure-id: procedure-id })
)

;; Get procedure by code
(define-read-only (get-procedure-by-code (code (string-ascii 20)))
  (match (map-get? procedure-code-lookup { code: code })
    lookup (map-get? procedures { procedure-id: (get procedure-id lookup) })
    none
  )
)

;; Get provider pricing
(define-read-only (get-provider-price (provider-id uint) (procedure-id uint))
  (map-get? provider-pricing { provider-id: provider-id, procedure-id: procedure-id })
)

;; Get insurance coverage
(define-read-only (get-coverage (insurance-plan (string-ascii 100)) (procedure-id uint))
  (map-get? insurance-coverage { insurance-plan: insurance-plan, procedure-id: procedure-id })
)

;; Get price history entry
(define-read-only (get-price-history-entry (price-entry-id uint))
  (map-get? price-history { price-entry-id: price-entry-id })
)

;; Check if authorized submitter
(define-read-only (is-authorized-submitter (address principal))
  (match (map-get? authorized-submitters { submitter: address })
    auth-record (get is-authorized auth-record)
    false
  )
)

;; Compare prices across providers for a procedure
(define-read-only (compare-provider-prices (procedure-id uint) (provider1-id uint) (provider2-id uint))
  (let
    (
      (price1 (map-get? provider-pricing { provider-id: provider1-id, procedure-id: procedure-id }))
      (price2 (map-get? provider-pricing { provider-id: provider2-id, procedure-id: procedure-id }))
    )
    (ok {
      provider1-price: price1,
      provider2-price: price2
    })
  )
)

;; Get total registered providers
(define-read-only (get-provider-count)
  (ok (var-get provider-counter))
)

;; Get total registered procedures
(define-read-only (get-procedure-count)
  (ok (var-get procedure-counter))
)

;; Get total price entries
(define-read-only (get-price-entry-count)
  (ok (var-get price-entry-counter))
)

;; Get contract owner
(define-read-only (get-contract-owner)
  (ok (var-get contract-owner))
)

