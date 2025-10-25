;; application-streamliner contract
;; Creates portable tenant profiles and manages the rental application process

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u200))
(define-constant err-not-found (err u201))
(define-constant err-unauthorized (err u202))
(define-constant err-already-exists (err u203))
(define-constant err-invalid-input (err u204))
(define-constant err-insufficient-funds (err u205))

;; Data Variables
(define-data-var application-nonce uint u0)
(define-data-var max-application-fee uint u50)

;; Data Maps
(define-map tenant-profiles
  { tenant: principal }
  {
    employment-verified: bool,
    credit-score: uint,
    annual-income: uint,
    rental-history-years: uint,
    references-count: uint,
    profile-complete: bool,
    created-at: uint,
    last-updated: uint
  }
)

(define-map applications
  { application-id: uint }
  {
    tenant: principal,
    listing-id: uint,
    landlord: principal,
    status: (string-ascii 20),
    application-fee: uint,
    fee-paid: bool,
    submitted-at: uint,
    processed-at: uint,
    move-in-date: uint
  }
)

(define-map landlord-reviews
  { landlord: principal, reviewer: principal }
  {
    rating: uint,
    maintenance-responsiveness: uint,
    property-condition: uint,
    communication: uint,
    review-text: (string-ascii 500),
    created-at: uint,
    verified-tenant: bool
  }
)

(define-map lease-negotiations
  { negotiation-id: uint }
  {
    tenant: principal,
    landlord: principal,
    listing-id: uint,
    proposed-rent: uint,
    proposed-deposit: uint,
    proposed-lease-length: uint,
    status: (string-ascii 20),
    tenant-message: (string-ascii 300),
    landlord-response: (string-ascii 300),
    created-at: uint,
    updated-at: uint
  }
)

(define-map security-deposits
  { deposit-id: uint }
  {
    tenant: principal,
    landlord: principal,
    amount: uint,
    deposit-date: uint,
    interest-rate: uint,
    released: bool,
    deductions: uint,
    release-date: uint
  }
)

(define-map roommate-profiles
  { seeker: principal }
  {
    budget: uint,
    preferred-location: (string-ascii 100),
    move-in-date: uint,
    cleanliness-score: uint,
    pet-friendly: bool,
    smoker: bool,
    overnight-guests: bool,
    active: bool
  }
)

;; Read-only functions
(define-read-only (get-tenant-profile (tenant principal))
  (map-get? tenant-profiles { tenant: tenant })
)

(define-read-only (get-application (application-id uint))
  (map-get? applications { application-id: application-id })
)

(define-read-only (get-landlord-review (landlord principal) (reviewer principal))
  (map-get? landlord-reviews { landlord: landlord, reviewer: reviewer })
)

(define-read-only (get-lease-negotiation (negotiation-id uint))
  (map-get? lease-negotiations { negotiation-id: negotiation-id })
)

(define-read-only (get-security-deposit (deposit-id uint))
  (map-get? security-deposits { deposit-id: deposit-id })
)

(define-read-only (get-roommate-profile (seeker principal))
  (map-get? roommate-profiles { seeker: seeker })
)

(define-read-only (get-max-application-fee)
  (ok (var-get max-application-fee))
)

(define-read-only (calculate-deposit-interest (deposit-id uint))
  (match (get-security-deposit deposit-id)
    deposit
      (let
        (
          (principal-amount (get amount deposit))
          (rate (get interest-rate deposit))
          (time-held (- stacks-block-height (get deposit-date deposit)))
        )
        (ok (/ (* principal-amount rate time-held) u100000))
      )
    err-not-found
  )
)

;; Public functions
(define-public (create-tenant-profile
  (employment-verified bool)
  (credit-score uint)
  (annual-income uint)
  (rental-history-years uint)
  (references-count uint)
)
  (let
    (
      (tenant tx-sender)
      (is-complete (and employment-verified (>= credit-score u600) (> references-count u0)))
    )
    (map-set tenant-profiles
      { tenant: tenant }
      {
        employment-verified: employment-verified,
        credit-score: credit-score,
        annual-income: annual-income,
        rental-history-years: rental-history-years,
        references-count: references-count,
        profile-complete: is-complete,
        created-at: stacks-block-height,
        last-updated: stacks-block-height
      }
    )
    (ok true)
  )
)

(define-public (submit-application
  (listing-id uint)
  (landlord principal)
  (application-fee uint)
  (move-in-date uint)
)
  (let
    (
      (tenant tx-sender)
      (new-app-id (+ (var-get application-nonce) u1))
      (profile (unwrap! (get-tenant-profile tenant) err-not-found))
    )
    (asserts! (get profile-complete profile) err-invalid-input)
    (asserts! (<= application-fee (var-get max-application-fee)) err-invalid-input)
    (map-set applications
      { application-id: new-app-id }
      {
        tenant: tenant,
        listing-id: listing-id,
        landlord: landlord,
        status: "pending",
        application-fee: application-fee,
        fee-paid: true,
        submitted-at: stacks-block-height,
        processed-at: u0,
        move-in-date: move-in-date
      }
    )
    (var-set application-nonce new-app-id)
    (ok new-app-id)
  )
)

(define-public (process-application (application-id uint) (approved bool))
  (let
    (
      (application (unwrap! (get-application application-id) err-not-found))
    )
    (asserts! (is-eq tx-sender (get landlord application)) err-unauthorized)
    (map-set applications
      { application-id: application-id }
      (merge application {
        status: (if approved "approved" "rejected"),
        processed-at: stacks-block-height
      })
    )
    (ok approved)
  )
)

(define-public (submit-landlord-review
  (landlord principal)
  (rating uint)
  (maintenance-responsiveness uint)
  (property-condition uint)
  (communication uint)
  (review-text (string-ascii 500))
)
  (let
    (
      (reviewer tx-sender)
    )
    (asserts! (<= rating u5) err-invalid-input)
    (asserts! (<= maintenance-responsiveness u5) err-invalid-input)
    (asserts! (<= property-condition u5) err-invalid-input)
    (asserts! (<= communication u5) err-invalid-input)
    (map-set landlord-reviews
      { landlord: landlord, reviewer: reviewer }
      {
        rating: rating,
        maintenance-responsiveness: maintenance-responsiveness,
        property-condition: property-condition,
        communication: communication,
        review-text: review-text,
        created-at: stacks-block-height,
        verified-tenant: true
      }
    )
    (ok true)
  )
)

(define-public (initiate-lease-negotiation
  (landlord principal)
  (listing-id uint)
  (proposed-rent uint)
  (proposed-deposit uint)
  (proposed-lease-length uint)
  (tenant-message (string-ascii 300))
)
  (let
    (
      (negotiation-id (+ (var-get application-nonce) u1))
    )
    (map-set lease-negotiations
      { negotiation-id: negotiation-id }
      {
        tenant: tx-sender,
        landlord: landlord,
        listing-id: listing-id,
        proposed-rent: proposed-rent,
        proposed-deposit: proposed-deposit,
        proposed-lease-length: proposed-lease-length,
        status: "pending",
        tenant-message: tenant-message,
        landlord-response: "",
        created-at: stacks-block-height,
        updated-at: stacks-block-height
      }
    )
    (ok negotiation-id)
  )
)

(define-public (respond-to-negotiation
  (negotiation-id uint)
  (accept bool)
  (landlord-response (string-ascii 300))
)
  (let
    (
      (negotiation (unwrap! (get-lease-negotiation negotiation-id) err-not-found))
    )
    (asserts! (is-eq tx-sender (get landlord negotiation)) err-unauthorized)
    (map-set lease-negotiations
      { negotiation-id: negotiation-id }
      (merge negotiation {
        status: (if accept "accepted" "rejected"),
        landlord-response: landlord-response,
        updated-at: stacks-block-height
      })
    )
    (ok accept)
  )
)

(define-public (create-security-deposit
  (tenant principal)
  (amount uint)
  (interest-rate uint)
)
  (let
    (
      (deposit-id (+ (var-get application-nonce) u1))
    )
    (map-set security-deposits
      { deposit-id: deposit-id }
      {
        tenant: tenant,
        landlord: tx-sender,
        amount: amount,
        deposit-date: stacks-block-height,
        interest-rate: interest-rate,
        released: false,
        deductions: u0,
        release-date: u0
      }
    )
    (ok deposit-id)
  )
)

(define-public (release-security-deposit
  (deposit-id uint)
  (deductions uint)
)
  (let
    (
      (deposit (unwrap! (get-security-deposit deposit-id) err-not-found))
    )
    (asserts! (is-eq tx-sender (get landlord deposit)) err-unauthorized)
    (asserts! (<= deductions (get amount deposit)) err-invalid-input)
    (map-set security-deposits
      { deposit-id: deposit-id }
      (merge deposit {
        released: true,
        deductions: deductions,
        release-date: stacks-block-height
      })
    )
    (ok true)
  )
)

(define-public (create-roommate-profile
  (budget uint)
  (preferred-location (string-ascii 100))
  (move-in-date uint)
  (cleanliness-score uint)
  (pet-friendly bool)
  (smoker bool)
  (overnight-guests bool)
)
  (begin
    (asserts! (<= cleanliness-score u5) err-invalid-input)
    (map-set roommate-profiles
      { seeker: tx-sender }
      {
        budget: budget,
        preferred-location: preferred-location,
        move-in-date: move-in-date,
        cleanliness-score: cleanliness-score,
        pet-friendly: pet-friendly,
        smoker: smoker,
        overnight-guests: overnight-guests,
        active: true
      }
    )
    (ok true)
  )
)

(define-public (deactivate-roommate-profile)
  (let
    (
      (profile (unwrap! (get-roommate-profile tx-sender) err-not-found))
    )
    (map-set roommate-profiles
      { seeker: tx-sender }
      (merge profile { active: false })
    )
    (ok true)
  )
)

(define-public (update-max-application-fee (new-fee uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (var-set max-application-fee new-fee)
    (ok true)
  )
)

;; title: application-streamliner
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

