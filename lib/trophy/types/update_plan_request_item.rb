# frozen_string_literal: true

module Trophy
  module Types
    # Changes to a plan. Fields you leave out don't change.
    class UpdatePlanRequestItem < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :price, -> { Integer }, optional: true, nullable: false

      field :interval, -> { Trophy::Types::AdminPlanInterval }, optional: true, nullable: false

      field :interval_count, -> { Integer }, optional: true, nullable: false, api_name: "intervalCount"

      field :worth, -> { Integer }, optional: true, nullable: false

      field :entitlement_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "entitlementIds"
    end
  end
end
