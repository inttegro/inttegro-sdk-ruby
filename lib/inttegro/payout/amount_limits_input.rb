# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"

module Inttegro
  class Payout
    # Inclusive payout amount range expressed in integral minor units.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] min
    #   Value of the `min` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `min`.
    #   @return [Integer]
    #
    # @!attribute [r] max
    #   Value of the `max` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `max`.
    #   @return [Integer]
    class AmountLimitsInput < T::Struct
      const :min, Integer
      const :max, Integer
    end
  end
end
