# frozen_string_literal: true
# typed: strict

module Inttegro
  module Resources
    # Client for automatic discount definitions.
    class Discounts
      # @param http [Inttegro::HTTPClient] configured transport used for each request
      def initialize(http)
        @http = T.let(http, Inttegro::HTTPClient)
      end

      # Create a discount definition.
      def create(payload, idempotency_key: nil)
        write("/discounts/create", payload, idempotency_key)
      end

      # Retrieve one discount definition.
      def lookup(discount_id:)
        @http.post_resource("/discounts/lookup", Inttegro::Offer::Discount, :discount, { discount_id: discount_id })
      end

      # Update mutable discount fields.
      def update(payload, idempotency_key: nil)
        write("/discounts/update", payload, idempotency_key)
      end

      # Retrieve a page of discounts.
      def page(payload)
        @http.post_resource("/discounts/page", Inttegro::Offer::DiscountPage, :page, payload)
      end

      # Archive a discount definition.
      def archive(discount_id:, idempotency_key: nil)
        write("/discounts/archive", { discount_id: discount_id }, idempotency_key)
      end

      private

      def write(path, payload, idempotency_key)
        @http.post_resource(
          path,
          Inttegro::Offer::Discount,
          :discount,
          payload,
          headers: idempotency_headers(idempotency_key)
        )
      end

      def idempotency_headers(key)
        key.to_s.strip.empty? ? {} : { "Idempotency-Key" => key }
      end
    end
  end
end
