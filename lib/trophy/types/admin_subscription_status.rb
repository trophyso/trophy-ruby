# frozen_string_literal: true

module Trophy
  module Types
    module AdminSubscriptionStatus
      extend Trophy::Internal::Types::Enum

      TRIALING = "trialing"
      ACTIVE = "active"
      PAST_DUE = "past_due"
      PAUSED = "paused"
      EXPIRED = "expired"
    end
  end
end
