# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "amount_limits_input"

module Inttegro
  class Payout
    # Typed representation of the set limits request limits amount object in the Inttegro API.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] ghs
    #   Inclusive payout amount range expressed in integral minor units.
    #
    #   Required in the API payload. Wire name: `ghs`.
    #   @return [Inttegro::Payout::AmountLimitsInput]
    class SetLimitsRequestLimitsAmount < T::Struct
      const :ghs, Inttegro::Payout::AmountLimitsInput
    end
  end
end
