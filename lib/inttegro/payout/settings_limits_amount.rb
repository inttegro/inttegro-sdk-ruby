# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "amount_limits"

module Inttegro
  class Payout
    # Inclusive payout amount ranges for currencies Upper currently supports for payouts.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] ghs
    #   Inclusive payout amount range. Values use the currency's smallest unit.
    #
    #   Required in the API payload. Wire name: `ghs`.
    #   @return [Inttegro::Payout::AmountLimits]
    class SettingsLimitsAmount < T::Struct
      const :ghs, Inttegro::Payout::AmountLimits
    end
  end
end
