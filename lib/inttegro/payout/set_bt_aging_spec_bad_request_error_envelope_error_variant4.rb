# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"

module Inttegro
  class Payout
    # Typed representation of the set bt aging spec bad request error envelope error variant4
    # object in the Inttegro API.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] cause
    #   Value of the `cause` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `cause`.
    #   @return [Object]
    #
    # @!attribute [r] code
    #   Value of the `code` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `code`.
    #   @return [Object]
    #
    # @!attribute [r] fix_code
    #   Value of the `fix_code` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `fix_code`.
    #   @return [Object]
    #
    # @!attribute [r] type
    #   Value of the `type` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `type`.
    #   @return [Object]
    #
    # @!attribute [r] url
    #   Value of the `url` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `url`.
    #   @return [Object]
    class SetBTAgingSpecBadRequestErrorEnvelopeErrorVariant4 < T::Struct
      const :cause, Object
      const :code, Object
      const :fix_code, Object
      const :type, Object
      const :url, Object
    end
  end
end
