# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "set_bt_aging_spec_bad_request_error_envelope_error_variant1"
require_relative "set_bt_aging_spec_bad_request_error_envelope_error_variant2"
require_relative "set_bt_aging_spec_bad_request_error_envelope_error_variant3"
require_relative "set_bt_aging_spec_bad_request_error_envelope_error_variant4"
require_relative "set_bt_aging_spec_bad_request_error_envelope_error_variant5"
require_relative "set_bt_aging_spec_bad_request_error_envelope_error_variant6"

module Inttegro
  class Payout
    # Typed representation of the set bt aging spec bad request error envelope object in the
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
    #   @return [Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant1, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant2, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant3, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant4, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant5, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant6]
    class SetBTAgingSpecBadRequestErrorEnvelope < T::Struct
      const :error, T.any(Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant1, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant2, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant3, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant4, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant5, Inttegro::Payout::SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant6)
    end
  end
end
