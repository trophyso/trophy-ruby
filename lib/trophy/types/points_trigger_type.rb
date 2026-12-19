# frozen_string_literal: true

module Trophy
  module Types
    module PointsTriggerType
      extend Trophy::Internal::Types::Enum

      METRIC = "metric"
      ACHIEVEMENT = "achievement"
      STREAK = "streak"
      TIME = "time"
      USER_CREATION = "user_creation"
      REWARD = "reward"
      ADJUSTMENT = "adjustment"
    end
  end
end
