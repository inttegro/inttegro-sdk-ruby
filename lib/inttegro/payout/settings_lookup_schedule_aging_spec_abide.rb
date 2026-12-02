# frozen_string_literal: true
# typed: strict

# Generated from openapi/commerce.yml by bin/generate-openapi-types. Do not edit.

require_relative "base"

module Inttegro
  class Payout
    # String-backed values accepted by the Inttegro API for
    # Inttegro::Payout::SettingsLookupScheduleAgingSpecAbide.
    #
    # Use the constants below when constructing a request. `#serialize` returns the documented
    # string wire value received from or sent to the API.
    #
    # @api public
    class SettingsLookupScheduleAgingSpecAbide < T::Enum
      enums do
        # Serialized wire value: `strictly`.
        # @return [Inttegro::Payout::SettingsLookupScheduleAgingSpecAbide]
        STRICTLY = new("strictly")
      end
    end
  end
end
