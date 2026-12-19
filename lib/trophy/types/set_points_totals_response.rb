# frozen_string_literal: true

module Trophy
  module Types
    # Response containing the totals set and any issues encountered.
    class SetPointsTotalsResponse < Internal::Types::Model
      field :totals, -> { Internal::Types::Array[Trophy::Types::PointsTotal] }, optional: false, nullable: false

      field :issues, -> { Internal::Types::Array[Trophy::Types::AdminIssue] }, optional: false, nullable: false
    end
  end
end
