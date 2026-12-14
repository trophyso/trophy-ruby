# frozen_string_literal: true

module Trophy
  module Types
    # A user's metric baseline.
    class MetricBaseline < Internal::Types::Model
      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

      field :metric_id, -> { String }, optional: false, nullable: false, api_name: "metricId"

      field :event_attribute, -> { Trophy::Types::MetricBaselineEventAttribute }, optional: true, nullable: false, api_name: "eventAttribute"

      field :value, -> { Integer }, optional: false, nullable: false

      field :total, -> { Integer }, optional: false, nullable: false

      field :completed_achievement_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "completedAchievementIds"
    end
  end
end
