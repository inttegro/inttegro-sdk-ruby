# frozen_string_literal: true
# typed: strict

module Inttegro
  module Resources
    # Client for promotion publication and lifecycle operations.
    class Promotions
      # @param http [Inttegro::HTTPClient] configured transport used for each request
      def initialize(http)
        @http = T.let(http, Inttegro::HTTPClient)
      end

      # Create a promotion.
      def create(payload, idempotency_key: nil)
        write("/promos/create", payload, idempotency_key)
      end

      # Retrieve one promotion.
      def lookup(promo_id:)
        @http.post_resource("/promos/lookup", Inttegro::Offer::Promotion, :promo, { promo_id: promo_id })
      end

      # Update mutable promotion fields.
      def update(payload, idempotency_key: nil)
        write("/promos/update", payload, idempotency_key)
      end

      # Retrieve a page of promotions and optional target definitions.
      def page(payload)
        @http.post_resource("/promos/page", Inttegro::Offer::PromotionPage, :page, payload)
      end

      # Activate a promotion.
      def activate(promo_id:, idempotency_key: nil)
        action("/promos/activate", promo_id, idempotency_key)
      end

      # Deactivate a promotion.
      def deactivate(promo_id:, idempotency_key: nil)
        action("/promos/deactivate", promo_id, idempotency_key)
      end

      # Change the end of a promotion schedule.
      def adjust_schedule(payload, idempotency_key: nil)
        write("/promos/adjust_schedule", payload, idempotency_key)
      end

      # Archive a promotion.
      def archive(promo_id:, idempotency_key: nil)
        action("/promos/archive", promo_id, idempotency_key)
      end

      private

      def action(path, promo_id, idempotency_key)
        write(path, { promo_id: promo_id }, idempotency_key)
      end

      def write(path, payload, idempotency_key)
        @http.post_resource(
          path,
          Inttegro::Offer::Promotion,
          :promo,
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
