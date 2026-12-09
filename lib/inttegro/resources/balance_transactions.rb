# frozen_string_literal: true
# typed: strict

module Inttegro
  module Resources
    # Read-only client for balance transactions recorded for the authenticated application.
    #
    # Access this resource through {Inttegro::Client#balance_transactions}.
    class BalanceTransactions
      # @param http [Inttegro::HTTPClient] configured transport used for each request
      def initialize(http)
        @http = T.let(http, Inttegro::HTTPClient)
      end

      # Retrieve one balance transaction by its identifier.
      #
      # @param transaction_id [String] unique balance transaction identifier
      # @return [Inttegro::BalanceTransaction] matching transaction
      def lookup(transaction_id:)
        @http.post_resource("/balance_transactions/lookup", Inttegro::BalanceTransaction, :transaction,
          { transaction_id: transaction_id }
        )
      end

      # Retrieve a page of balance transactions.
      #
      # @param payload [Hash, Inttegro::BalanceTransaction::PageRequest] pagination and filter fields
      # @return [Inttegro::BalanceTransaction::Page] typed page of transactions
      def page(payload = {})
        raw = payload.is_a?(T::Struct) ? payload.serialize : payload
        pagination = raw.dup
        # The API requires both keys. Preserve explicit zero because page zero
        # requests an empty page.
        if pagination.key?(:page_number)
          pagination[:page_number] = 1 if pagination[:page_number].nil?
        elsif pagination.key?("page_number")
          pagination["page_number"] = 1 if pagination["page_number"].nil?
        else
          pagination[:page_number] = 1
        end
        if pagination.key?(:page_size)
          pagination[:page_size] = 20 if pagination[:page_size].nil?
        elsif pagination.key?("page_size")
          pagination["page_size"] = 20 if pagination["page_size"].nil?
        else
          pagination[:page_size] = 20
        end
        @http.post_resource("/balance_transactions/page", Inttegro::BalanceTransaction::Page, :page,
          pagination
        )
      end
    end
  end
end
