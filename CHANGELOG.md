## [Unreleased]

## [14.0.0] - 2026-12-09

- **Breaking:** renamed `Price::PriceParams` to `Price::Params`.
- **Breaking:** aligned balance-transaction models to the public contract, including payment amount partitions.

## [13.2.0] - 2026-12-04

- Added typed coupon, discount, and promotion resources covering their complete
  public operation sets.

## [13.1.0] - 2026-12-02

- Added strongly typed payout settings operations for configuring GHS amount
  limits and selecting the balance-transaction aging specification.

## [13.0.0] - 2026-11-23

- **Breaking:** removed provider-specific Chime delivery-event fields and the
  internal email-event ingestion model from the public SDK.
- **Breaking:** removed legacy OTP gateway selection, private document-delivery
  failure details, and financial-account fields the API does not return.
- Tightened application capability and model serialization around the public
  response contract.
- Added typed lookup of effective, non-secret Chime delivery settings.

## [12.1.0] - 2026-11-07

- Added typed response-projection metadata with resource-level `pick` and
  `omit` selections.
- Restricted idempotency keys to request metadata and the `Idempotency-Key`
  header.

## [12.0.0] - 2026-11-06

- **Breaking:** renamed the children-policy and operating-policy
  balance-transaction aging identifier from `public_id` to `id` to match the
  public API contract.
- Added active children-policy projections to typed application create, lookup,
  and update responses.
- Added immutable version lookup and page history for children and operating
  policies.
- Added typed payout balance-transaction allocation statuses.

## [11.1.0] - 2026-11-05

- Added typed private-beta children-policy lookup and operating-policy create,
  lookup, and versioned update endpoints.
- Added typed operating-policy selection to application create and update,
  together with gated operating-policy projections on application responses.

## [11.0.0] - 2026-10-14

- **Breaking:** replaced the legacy flat payout minimum with typed
  `limits.amount.min` and `limits.amount.max` values.
- **Breaking:** reshaped application placement relationships around a typed
  parent identity.
- Added typed payment and payout capability lookup for the authenticated app.
- Added payment receipt data separately from invoice data.

## [10.0.0] - 2026-10-05

- **Breaking:** replaced the payout status `invalid` with `failed`.
- Added typed payout failure details with a stable reason, caller-safe detail,
  retry guidance, and a separate lifecycle timestamp.
- Added the application-scoped financial-account fingerprint to typed
  responses.

## [9.3.0] - 2026-10-03

- Added typed hosted Buy-page text overrides to Purchase Intent create,
  update, and response models, including explicit default restoration.

## [9.2.2] - 2026-10-02

- Restored the broad Inttegro API description while retaining searchable gem
  metadata.

## [9.2.1] - 2026-10-02

- Clarified the gem's GHS checkout and Ghana Mobile Money use cases in its
  searchable RubyGems metadata and quickstart.

## [9.2.0] - 2026-10-01

- Added typed fixed and customer-selected catalog price definitions, suggested
  contribution amounts, and order line items that couple a catalog price with
  the amount selected by the customer.

## [9.1.0] - 2026-09-27

- Added the required application-scoped customer fingerprint to typed customer
  responses for possible duplicate-record detection.

## [9.0.0] - 2026-09-23

- Breaking: replaced payout `balance_transactions` ID strings with typed
  contribution values containing the source transaction's original amount and
  the exact amount allocated to the payout.
- Added complete payment balance-transaction allocation history together with
  available, pending, and spent amount partitions.

## [8.1.0] - 2026-09-21

- Added typed search across customers, financial accounts, orders, payouts, and
  products, including filters, facets, sorting, cursor pagination, totals, and
  freshness metadata.
- Added typed verification purposes for OTP initiation requests.

## [8.0.0] - 2026-09-16

- Breaking: replaced generic custom-data hashes with immutable Sorbet-typed
  `CustomData`, `CustomDataInput`, and `CustomDataPatch` values.
- Preserved open-ended JSON request values while making replacement and merge
  behavior explicit and validating custom-data size and key limits.
- Kept customer billing and shipping addresses represented by their native
  typed request and response models throughout serialization.

## [7.0.0] - 2026-09-14

- Breaking: replaced payout hashes and generic payloads with named request,
  response, settings, page, error, and destination objects.
- Made `ghs` the explicit supported payout-destination accessor and exposed
  payout timestamps as `Time` values.
- Removed server-internal purchase-intent activity response models and exposed
  refund order and cancellation context.

## [6.1.0] - 2026-09-12

- Added opt-in response envelopes that expose status, headers, request IDs,
  retry hints, and response metadata without changing existing resource return
  values.

## [6.0.1] - 2026-09-11

- Corrected the resource-namespace examples to show Ruby's class-backed layout accurately.

## [6.0.0] - 2026-09-11

- Breaking: moved related models and enums from the `Inttegro` root beneath their primary resource classes, such as `Inttegro::Payment::Status`, with one public type per file.
- Breaking: removed the obsolete root and plural-module compatibility aliases.
- Added focused question and accessor methods for common resource state, actionability, amounts, customers, and payment methods.
- Expanded and automatically verified the API documentation for resource types, enum values, and client operations.

## [5.0.0] - 2026-09-10

- Breaking: replaced generic hashes with named models for balances, purchase intents, products, payment methods, payments, and orders.
- Breaking: exposed API timestamps as `Time` values and accepted `Time` values in timestamp request fields.

## [4.3.1] - 2026-09-08

- Tightened financial-account and payment-method response models to exclude internal platform fields.

## [4.3.0] - 2026-09-06

- Added opt-in, typed error reporting to application-owned collectors with privacy-safe payloads, stable fingerprints, isolated reporter failures, and no reporting work when unconfigured.

## [4.2.2] - 2026-09-04

- Constrained OpenTelemetry dependencies to releases that preserve the SDK's Ruby 3.0 runtime support, while declaring `logger` for Ruby 4 compatibility.

## [4.2.1] - 2026-09-04

- Aligned the SDK parity test with hosted-checkout routes that are intentionally handled by the client.
- Refreshed generated declarations from the OpenAPI commit pinned by CI and release automation.

## [4.2.0] - 2026-09-04

- Added vendor-neutral OpenTelemetry spans for logical SDK operations, HTTP attempts, response receipt, decoding, and safe failure categories.
- Added W3C trace-context propagation plus global or per-client tracer-provider configuration.
- Kept request bodies, credentials, resource identifiers, dynamic URLs, and exception details out of telemetry.

## [4.1.0] - 2026-09-03

- Added focused `Inttegro::Wallets` and `Inttegro::BankAccounts` modules for financial-account variants.
- Preserved the generated root constants for compatibility.

## [4.0.2] - 2026-09-03

- Normalize legacy uppercase currency values when decoding typed amount responses while keeping lowercase wire values for requests.
- Restore the product identifier on typed catalog-price responses.

## [4.0.1] - 2026-09-03

- Breaking: renamed order-prefixed payment models to semantic payment domain types.
- Added focused `Inttegro::Money` access for amount types and separated request and response price shapes.
- Kept generated transport response and envelope constants private while resource methods return domain objects directly.

## [3.0.1] - 2026-09-03

- Corrected the release-verification example to reference the current package version.

## [3.0.0] - 2026-09-03

- Breaking: resource methods now unwrap transport payloads and return domain objects and pages directly.
- Hid response and envelope classes from the public constant surface and replaced response-oriented nested financial-account names.
- Removed the explicit `Enums` namespace and exposed enum types directly from `Inttegro`.

## [2.0.0] - 2026-09-02

- Breaking: moved generated request, response, and domain types from `Inttegro::Models` to `Inttegro`.
- Breaking: moved generated enum types from `Inttegro::Enums` to `Inttegro`.
- Renamed the generated API error schema to `Inttegro::ErrorPayload` to avoid colliding with the SDK exception.

## [1.0.0] - 2026-09-01

- Breaking: rename the gem, root module, require paths, and generated RBI namespace to `inttegro` and `Inttegro`.
- Add `typed: strict` Sorbet coverage, runtime signatures, and packaged RBI
  declarations for every client resource, endpoint method, model, and enum.
- Remove Sorbet escape hatches from the SDK type surface, validate custom HTTP
  adapter responses at the transport boundary, and reject generic response
  fallbacks for documented endpoints.
- Generate immutable `T::Struct` request and response resources plus real
  `T::Enum` values from the public OpenAPI contract.
- Add exact response typing for every documented JSON operation and local/CI
  drift checks that fail when OpenAPI, generated models, or resource RBIs differ.
- Remove the financial-account archive and verification SDK methods because the
  current API does not implement them and exposes no successful response shape.
- Align package metadata, examples, and the transport user agent with the public Inttegro service name.
