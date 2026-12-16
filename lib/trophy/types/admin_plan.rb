# frozen_string_literal: true

module Trophy
  module Types
    # A plan. Amounts are in your settings' `currency`.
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
