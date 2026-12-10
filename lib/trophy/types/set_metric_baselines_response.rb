# frozen_string_literal: true

module Trophy
  module Types
    # Response containing the baselines set and any issues encountered.
    class SetMetricBaselinesResponse < Internal::Types::Model
      field :baselines, -> { Internal::Types::Array[Trophy::Types::MetricBaseline] }, optional: false, nullable: false

      field :issues, -> { Internal::Types::Array[Trophy::Types::AdminIssue] }, optional: false, nullable: false
    end
  end
end
