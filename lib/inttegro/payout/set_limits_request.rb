# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "set_limits_request_limits"

module Inttegro
  class Payout
    # Application-specific payout amount ranges to patch, keyed by lowercase ISO currency code.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] limits
    #   Value of the `limits` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `limits`.
    #   @return [Inttegro::Payout::SetLimitsRequestLimits]
    class SetLimitsRequest < T::Struct
      const :limits, Inttegro::Payout::SetLimitsRequestLimits
    end
  end
end
