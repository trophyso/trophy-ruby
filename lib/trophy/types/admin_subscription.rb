# frozen_string_literal: true

module Trophy
  module Types
    # A user's subscription to one of your plans.
    class AdminSubscription < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

      field :key, -> { String }, optional: false, nullable: false

      field :source, -> { Trophy::Types::AdminSubscriptionSource }, optional: false, nullable: false

      field :plan, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :status, -> { Trophy::Types::AdminSubscriptionStatus }, optional: false, nullable: false

      field :will_renew, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "willRenew"

      field :interval, -> { Trophy::Types::AdminPlanInterval }, optional: true, nullable: false

      field :interval_count, -> { Integer }, optional: true, nullable: false, api_name: "intervalCount"

      field :price, -> { Integer }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :started_at, -> { String }, optional: false, nullable: false, api_name: "startedAt"

      field :trial_ends_at, -> { String }, optional: true, nullable: false, api_name: "trialEndsAt"

      field :period_ends_at, -> { String }, optional: true, nullable: false, api_name: "periodEndsAt"

      field :ended_at, -> { String }, optional: true, nullable: false, api_name: "endedAt"

      field :created, -> { String }, optional: false, nullable: false

      field :updated, -> { String }, optional: false, nullable: false
    end
  end
end
