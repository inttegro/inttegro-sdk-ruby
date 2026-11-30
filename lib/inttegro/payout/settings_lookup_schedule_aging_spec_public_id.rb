# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"

module Inttegro
  class Payout
    # String-backed values accepted by the Inttegro API for
    # Inttegro::Payout::SettingsLookupScheduleAgingSpecPublicId.
    #
    # Use the constants below when constructing a request. `#serialize` returns the documented
    # string wire value received from or sent to the API.
    #
    # @api public
    class SettingsLookupScheduleAgingSpecPublicId < T::Enum
      enums do
        # Serialized wire value: `bt_aging_spec_immediate`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecPublicId]
        BT_AGING_SPEC_IMMEDIATE = new("bt_aging_spec_immediate")
        # Serialized wire value: `bt_aging_spec_24_hourly`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecPublicId]
        BT_AGING_SPEC_24_HOURLY = new("bt_aging_spec_24_hourly")
        # Serialized wire value: `bt_aging_spec_48_hourly`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecPublicId]
        BT_AGING_SPEC_48_HOURLY = new("bt_aging_spec_48_hourly")
        # Serialized wire value: `bt_aging_spec_168_hourly`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecPublicId]
        BT_AGING_SPEC_168_HOURLY = new("bt_aging_spec_168_hourly")
      end
    end
  end
end
