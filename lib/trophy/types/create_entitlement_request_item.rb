# frozen_string_literal: true

module Trophy
  module Types
    # An entitlement to create.
    class CreateEntitlementRequestItem < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: true, nullable: false
    end
  end
end
