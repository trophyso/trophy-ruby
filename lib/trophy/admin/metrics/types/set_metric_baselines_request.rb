# frozen_string_literal: true

module Trophy
  module Admin
    module Metrics
      module Types
        class SetMetricBaselinesRequest < Internal::Types::Model
          field :baselines, -> { Internal::Types::Array[Trophy::Admin::Metrics::Types::SetMetricBaselinesRequestBaselinesItem] }, optional: false, nullable: false

          field :notify, -> { Internal::Types::Boolean }, optional: true, nullable: false
        end
      end
    end
  end
end
