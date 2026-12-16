# frozen_string_literal: true

module Trophy
  module Types
    # Response containing updated entitlements and any per-item issues identified by entitlement ID.
    class UpdateEntitlementsResponse < Internal::Types::Model
      field :updated, -> { Internal::Types::Array[Trophy::Types::AdminEntitlement] }, optional: false, nullable: false

      field :issues, -> { Internal::Types::Array[Trophy::Types::AdminIssue] }, optional: false, nullable: false
    end
  end
end
