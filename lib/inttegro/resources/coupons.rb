# frozen_string_literal: true
# typed: strict

module Inttegro
  module Resources
    # Client for reusable coupon definitions.
    class Coupons
      # @param http [Inttegro::HTTPClient] configured transport used for each request
      def initialize(http)
        @http = T.let(http, Inttegro::HTTPClient)
      end

      # Create a coupon definition.
      def create(payload, idempotency_key: nil)
        write("/coupons/create", payload, idempotency_key)
      end

      # Retrieve one coupon definition.
      def lookup(coupon_id:)
        @http.post_resource("/coupons/lookup", Inttegro::Offer::Coupon, :coupon, { coupon_id: coupon_id })
      end

      # Update mutable coupon fields.
      def update(payload, idempotency_key: nil)
        write("/coupons/update", payload, idempotency_key)
      end

      # Retrieve a page of coupons.
      def page(payload)
        @http.post_resource("/coupons/page", Inttegro::Offer::CouponPage, :page, payload)
      end

      # Archive a coupon definition.
      def archive(coupon_id:, idempotency_key: nil)
        write("/coupons/archive", { coupon_id: coupon_id }, idempotency_key)
      end

      private

      def write(path, payload, idempotency_key)
        @http.post_resource(
          path,
          Inttegro::Offer::Coupon,
          :coupon,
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
