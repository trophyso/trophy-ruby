# frozen_string_literal: true

module Trophy
  module Types
    module AdminSubscriptionSource
      extend Trophy::Internal::Types::Enum

      API = "api"
      STRIPE = "stripe"
      REVENUECAT = "revenuecat"
    end
  end
end
