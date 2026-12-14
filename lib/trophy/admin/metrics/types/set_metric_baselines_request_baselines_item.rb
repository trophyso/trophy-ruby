# frozen_string_literal: true

module Trophy
  module Admin
    module Metrics
      module Types
        class SetMetricBaselinesRequestBaselinesItem < Internal::Types::Model
          field :user, -> { Trophy::Types::AdminUpsertedUser }, optional: false, nullable: false

          field :metric_id, -> { String }, optional: false, nullable: false, api_name: "metricId"

          field :event_attribute, -> { Trophy::Types::MetricBaselineEventAttribute }, optional: true, nullable: false, api_name: "eventAttribute"

          field :value, -> { Integer }, optional: false, nullable: false
        end
      end
    end
  end
end
