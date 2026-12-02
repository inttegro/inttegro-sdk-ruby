# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "canonical_bt_aging_spec_abide"
require_relative "canonical_bt_aging_spec_label"
require_relative "canonical_bt_aging_spec_public_id"
require_relative "canonical_bt_aging_spec_t_plus"

module Inttegro
  class Payout
    # Canonical public balance-transaction ageing tuple emitted by Upper.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] abide
    #   Value of the `abide` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `abide`.
    #   @return [Inttegro::Payout::CanonicalBTAgingSpecAbide]
    #
    # @!attribute [r] public_id
    #   Value of the `public_id` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `public_id`.
    #   @return [Inttegro::Payout::CanonicalBTAgingSpecPublicId]
    #
    # @!attribute [r] label
    #   Value of the `label` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `label`.
    #   @return [Inttegro::Payout::CanonicalBTAgingSpecLabel]
    #
    # @!attribute [r] t_plus
    #   Value of the `t_plus` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `t_plus`.
    #   @return [Inttegro::Payout::CanonicalBTAgingSpecTPlus]
    class CanonicalBTAgingSpec < T::Struct
      const :abide, Inttegro::Payout::CanonicalBTAgingSpecAbide
      const :public_id, Inttegro::Payout::CanonicalBTAgingSpecPublicId
      const :label, Inttegro::Payout::CanonicalBTAgingSpecLabel
      const :t_plus, Inttegro::Payout::CanonicalBTAgingSpecTPlus
    end
  end
end
