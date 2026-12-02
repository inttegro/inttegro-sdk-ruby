# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "bt_aging_spec_selection_id"

module Inttegro
  class Payout
    # Typed representation of the bt aging spec selection object in the Inttegro API.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] id
    #   Canonical public identifier. Internal identifiers and derived fields are not accepted.
    #
    #   Required in the API payload. Wire name: `id`.
    #   @return [Inttegro::Payout::BTAgingSpecSelectionId]
    class BTAgingSpecSelection < T::Struct
      const :id, Inttegro::Payout::BTAgingSpecSelectionId
    end
  end
end
