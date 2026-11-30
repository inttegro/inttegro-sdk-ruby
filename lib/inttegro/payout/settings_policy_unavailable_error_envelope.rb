# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "settings_policy_unavailable_error_envelope_error_variant1"
require_relative "settings_policy_unavailable_error_envelope_error_variant2"
require_relative "settings_policy_unavailable_error_envelope_error_variant3"
require_relative "settings_policy_unavailable_error_envelope_error_variant4"

module Inttegro
  class Payout
    # Typed representation of the settings policy unavailable error envelope object in the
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
    #   @return [Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant1, Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant2, Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant3, Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant4]
    class SettingsPolicyUnavailableErrorEnvelope < T::Struct
      const :error, T.any(Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant1, Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant2, Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant3, Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant4)

      extend T::Sig

      sig { params(hash: T::Hash[String, Object], strict: T::Boolean).returns(T.attached_class) }
      def self.from_hash(hash, strict = false)
        data = hash.dup
        if (error_value = data["error"]).is_a?(Hash)
          data["error"] = case error_value["code"]
          when "idempotency_storage_unavailable"
            Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant1.from_hash(error_value)
          when "idempotency_key_generation_failed"
            Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant2.from_hash(error_value)
          when "payout_policy_unavailable"
            Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant3.from_hash(error_value)
          when "endpoint_unavailable"
            Inttegro::Payout::SettingsPolicyUnavailableErrorEnvelopeErrorVariant4.from_hash(error_value)
          else
            error_value
          end
        end
        super(data, strict)
      end
    end
  end
end
