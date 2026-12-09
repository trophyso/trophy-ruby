# frozen_string_literal: true

module Trophy
  module Types
    # Response containing updated plans and any per-item issues identified by plan ID.
    class UpdatePlansResponse < Internal::Types::Model
      field :updated, -> { Internal::Types::Array[Trophy::Types::AdminPlan] }, optional: false, nullable: false

      field :issues, -> { Internal::Types::Array[Trophy::Types::AdminIssue] }, optional: false, nullable: false
    end
  end
end
