# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"

module Inttegro
  class Payout
    # String-backed values accepted by the Inttegro API for
    # Inttegro::Payout::SettingsLookupScheduleAgingSpecTPlus.
    #
    # Use the constants below when constructing a request. `#serialize` returns the documented
    # string wire value received from or sent to the API.
    #
    # @api public
    class SettingsLookupScheduleAgingSpecTPlus < T::Enum
      enums do
        # Serialized wire value: `0h`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecTPlus]
        VALUE_0H = new("0h")
        # Serialized wire value: `24h`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecTPlus]
        VALUE_24H = new("24h")
        # Serialized wire value: `48h`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecTPlus]
        VALUE_48H = new("48h")
        # Serialized wire value: `168h`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecTPlus]
        VALUE_168H = new("168h")
      end
    end
  end
end
