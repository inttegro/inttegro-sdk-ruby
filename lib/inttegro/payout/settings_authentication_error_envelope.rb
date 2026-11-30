# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "settings_authentication_error_envelope_error_variant1"
require_relative "settings_authentication_error_envelope_error_variant2"

module Inttegro
  class Payout
    # Typed representation of the settings authentication error envelope object in the Inttegro
    # API.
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
    #   @return [Inttegro::Payout::SettingsAuthenticationErrorEnvelopeErrorVariant1, Inttegro::Payout::SettingsAuthenticationErrorEnvelopeErrorVariant2]
    class SettingsAuthenticationErrorEnvelope < T::Struct
      const :error, T.any(Inttegro::Payout::SettingsAuthenticationErrorEnvelopeErrorVariant1, Inttegro::Payout::SettingsAuthenticationErrorEnvelopeErrorVariant2)

      extend T::Sig

      sig { params(hash: T::Hash[String, Object], strict: T::Boolean).returns(T.attached_class) }
      def self.from_hash(hash, strict = false)
        data = hash.dup
        if (error_value = data["error"]).is_a?(Hash)
          data["error"] = case error_value["code"]
          when "authentication_failed"
            Inttegro::Payout::SettingsAuthenticationErrorEnvelopeErrorVariant1.from_hash(error_value)
          when "endpoint_authentication_required"
            Inttegro::Payout::SettingsAuthenticationErrorEnvelopeErrorVariant2.from_hash(error_value)
          else
            error_value
          end
        end
        super(data, strict)
      end
    end
  end
end
