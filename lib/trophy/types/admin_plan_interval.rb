# frozen_string_literal: true

module Trophy
  module Types
    module AdminPlanInterval
      extend Trophy::Internal::Types::Enum

      DAY = "day"
      WEEK = "week"
      MONTH = "month"
      YEAR = "year"
    end
  end
end
