# frozen_string_literal: true

module Trophy
  module Types
    # Response containing the subscriptions written and any per-item issues.
    class SetSubscriptionsResponse < Internal::Types::Model
      field :subscriptions, -> { Internal::Types::Array[Trophy::Types::AdminSubscription] }, optional: false, nullable: false

      field :issues, -> { Internal::Types::Array[Trophy::Types::AdminIssue] }, optional: false, nullable: false
    end
  end
end
