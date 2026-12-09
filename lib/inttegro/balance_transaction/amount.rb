# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"

module Inttegro
  class BalanceTransaction
    # Typed representation of the amount object in the Inttegro API.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] currency
    #   Currency code as stored on the transaction
    #
    #   Required in the API payload. Wire name: `currency`.
    #   @return [String]
    #
    # @!attribute [r] value
    #   Unsigned amount in the currency's smallest unit
    #
    #   Required in the API payload. Wire name: `value`.
    #   @return [Integer]
    #
    # @!attribute [r] available
    #   Portion still available for a refund or payout, in the currency's smallest unit.
    #
    #   Optional in the API payload; omitted values default to `nil`. Wire name: `available`.
    #   @return [Integer, nil]
    #
    # @!attribute [r] pending
    #   Portion temporarily committed to unresolved refunds or payouts, in the currency's smallest
    #   unit.
    #
    #   Optional in the API payload; omitted values default to `nil`. Wire name: `pending`.
    #   @return [Integer, nil]
    #
    # @!attribute [r] spent
    #   Portion permanently consumed by completed refunds or payouts, in the currency's smallest
    #   unit.
    #
    #   Optional in the API payload; omitted values default to `nil`. Wire name: `spent`.
    #   @return [Integer, nil]
    class Amount < T::Struct
      const :currency, String
      const :value, Integer
      const :available, T.nilable(Integer), default: nil
      const :pending, T.nilable(Integer), default: nil
      const :spent, T.nilable(Integer), default: nil
    end
  end
end
