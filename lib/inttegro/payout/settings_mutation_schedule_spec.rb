# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"
require_relative "settings_mutation_schedule_spec_abide"
require_relative "settings_mutation_schedule_spec_label"
require_relative "settings_mutation_schedule_spec_public_id"
require_relative "settings_mutation_schedule_spec_t_plus"

module Inttegro
  class Payout
    # Canonical ageing tuple returned after a payout-settings mutation.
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
    #   @return [Inttegro::Payout::SettingsMutationScheduleSpecAbide]
    #
    # @!attribute [r] public_id
    #   Value of the `public_id` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `public_id`.
    #   @return [Inttegro::Payout::SettingsMutationScheduleSpecPublicId]
    #
    # @!attribute [r] label
    #   Value of the `label` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `label`.
    #   @return [Inttegro::Payout::SettingsMutationScheduleSpecLabel]
    #
    # @!attribute [r] t_plus
    #   Value of the `t_plus` field in the Inttegro API payload.
    #
    #   Required in the API payload. Wire name: `t_plus`.
    #   @return [Inttegro::Payout::SettingsMutationScheduleSpecTPlus]
    class SettingsMutationScheduleSpec < T::Struct
      const :abide, Inttegro::Payout::SettingsMutationScheduleSpecAbide
      const :public_id, Inttegro::Payout::SettingsMutationScheduleSpecPublicId
      const :label, Inttegro::Payout::SettingsMutationScheduleSpecLabel
      const :t_plus, Inttegro::Payout::SettingsMutationScheduleSpecTPlus
    end
  end
end
