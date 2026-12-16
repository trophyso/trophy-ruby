# frozen_string_literal: true

module Trophy
  module Types
    # Response containing created entitlements and any per-item issues.
    class CreateEntitlementsResponse < Internal::Types::Model
      field :created, -> { Internal::Types::Array[Trophy::Types::AdminEntitlement] }, optional: false, nullable: false

      field :issues, -> { Internal::Types::Array[Trophy::Types::AdminIssue] }, optional: false, nullable: false
    end
  end
end
