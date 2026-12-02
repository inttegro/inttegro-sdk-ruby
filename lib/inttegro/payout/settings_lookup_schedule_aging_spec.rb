# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "settings_lookup_schedule_aging_spec_abide"
require_relative "settings_lookup_schedule_aging_spec_label"
require_relative "settings_lookup_schedule_aging_spec_public_id"
require_relative "settings_lookup_schedule_aging_spec_t_plus"

module Inttegro
  class Payout
    # Canonical ageing tuple returned by payout-settings lookup.
    #
    # This generated model is immutable. Construct it with `.new`, or decode a string-keyed API
    # payload with `.from_hash`. `#serialize` produces a string-keyed hash using the original wire
    # field names and serialized enum values.
    #
    # @api public
    #
    # @!attribute [r] abide
    #   Value of the `abide` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `abide`.
    #   @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecAbide]
    #
    # @!attribute [r] public_id
    #   Value of the `public_id` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `public_id`.
    #   @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecPublicId]
    #
    # @!attribute [r] label
    #   Value of the `label` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `label`.
    #   @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecLabel]
    #
    # @!attribute [r] t_plus
    #   Value of the `t_plus` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `t_plus`.
    #   @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecTPlus]
    class SettingsLookupScheduleAgingSpec < T::Struct
      const :abide, Inttegro::Payout::SettingsLookupScheduleAgingSpecAbide
      const :public_id, Inttegro::Payout::SettingsLookupScheduleAgingSpecPublicId
      const :label, Inttegro::Payout::SettingsLookupScheduleAgingSpecLabel
      const :t_plus, Inttegro::Payout::SettingsLookupScheduleAgingSpecTPlus
    end
  end
end
