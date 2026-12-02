# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"

module Inttegro
  class Payout
    # String-backed values accepted by the Inttegro API for
    # Inttegro::Payout::SettingsMutationScheduleSpecLabel.
    #
    # Use the constants below when constructing a request. `#serialize` returns the documented
    # string wire value received from or sent to the API.
    #
    # @api public
    class SettingsMutationScheduleSpecLabel < T::Enum
      enums do
        # Serialized wire value: `immediate`.
        # @return [Inttegro::Payout::SettingsMutationScheduleSpecLabel]
        IMMEDIATE = new("immediate")
        # Serialized wire value: `24_hours`.
        # @return [Inttegro::Payout::SettingsMutationScheduleSpecLabel]
        VALUE_24_HOURS = new("24_hours")
        # Serialized wire value: `48_hours`.
        # @return [Inttegro::Payout::SettingsMutationScheduleSpecLabel]
        VALUE_48_HOURS = new("48_hours")
        # Serialized wire value: `168_hours`.
        # @return [Inttegro::Payout::SettingsMutationScheduleSpecLabel]
        VALUE_168_HOURS = new("168_hours")
      end
    end
  end
end
