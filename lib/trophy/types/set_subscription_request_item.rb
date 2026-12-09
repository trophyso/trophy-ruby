# frozen_string_literal: true

module Trophy
  module Types
    # The subscription's current state. Fields you leave out reset to their defaults. Times are ISO 8601; without an
    # offset, they're in the user's timezone.
    class SetSubscriptionRequestItem < Internal::Types::Model
      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

      field :key, -> { String }, optional: false, nullable: false

      field :plan, -> { String }, optional: false, nullable: false

      field :status, -> { Trophy::Types::AdminSubscriptionStatus }, optional: false, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :will_renew, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "willRenew"

      field :interval, -> { Trophy::Types::AdminPlanInterval }, optional: true, nullable: false

      field :interval_count, -> { Integer }, optional: true, nullable: false, api_name: "intervalCount"

      field :price, -> { Integer }, optional: true, nullable: false

      field :currency, -> { Trophy::Types::AdminCurrency }, optional: true, nullable: false

      field :started_at, -> { String }, optional: true, nullable: false, api_name: "startedAt"

      field :trial_ends_at, -> { String }, optional: true, nullable: false, api_name: "trialEndsAt"

      field :period_ends_at, -> { String }, optional: true, nullable: false, api_name: "periodEndsAt"

      field :ended_at, -> { String }, optional: true, nullable: false, api_name: "endedAt"

      field :amount, -> { Integer }, optional: true, nullable: false
    end
  end
end
