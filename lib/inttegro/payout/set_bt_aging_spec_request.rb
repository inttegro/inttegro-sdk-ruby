# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "bt_aging_spec_selection"

module Inttegro
  class Payout
    # Canonical public balance-transaction ageing specification to apply.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] bt_aging_spec
    #   Value of the `bt_aging_spec` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `bt_aging_spec`.
    #   @return [Inttegro::Payout::BTAgingSpecSelection]
    class SetBTAgingSpecRequest < T::Struct
      const :bt_aging_spec, Inttegro::Payout::BTAgingSpecSelection
    end
  end
end
