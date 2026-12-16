# frozen_string_literal: true

module Trophy
  module Types
    # An entitlement unlocked by one or more plans.
    class AdminEntitlement < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: true, nullable: false
    end
  end
end
