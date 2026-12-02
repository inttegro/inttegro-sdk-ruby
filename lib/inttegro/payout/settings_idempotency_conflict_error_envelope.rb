# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "settings_idempotency_conflict_error_envelope_error"

module Inttegro
  class Payout
    # Typed representation of the settings idempotency conflict error envelope object in the
    # Inttegro API.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] error
    #   Value of the `error` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `error`.
    #   @return [Inttegro::Payout::SettingsIdempotencyConflictErrorEnvelopeError]
    class SettingsIdempotencyConflictErrorEnvelope < T::Struct
      const :error, Inttegro::Payout::SettingsIdempotencyConflictErrorEnvelopeError
    end
  end
end
