# frozen_string_literal: true

module Trophy
  module Types
    # Changes to an entitlement. Fields you leave out don't change.
    class UpdateEntitlementRequestItem < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :description, -> { String }, optional: true, nullable: false
    end
  end
end
