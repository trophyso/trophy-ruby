# frozen_string_literal: true

module Trophy
  module Types
    # A plan: a tier users pay for, like Pro, whatever their billing period. Its price and interval are its usual price,
    # which subscriptions default to; each subscription keeps its own. Amounts are in your settings' `currency`.
    class AdminPlan < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :price, -> { Integer }, optional: true, nullable: false

      field :interval, -> { Trophy::Types::AdminPlanInterval }, optional: true, nullable: false

      field :interval_count, -> { Integer }, optional: true, nullable: false, api_name: "intervalCount"

      field :worth, -> { Integer }, optional: false, nullable: false

      field :entitlement_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "entitlementIds"
    end
  end
end
