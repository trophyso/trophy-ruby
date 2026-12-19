# frozen_string_literal: true

module Trophy
  module Admin
    module Points
      module Types
        class SetPointsTotalsRequest < Internal::Types::Model
          field :totals, -> { Internal::Types::Array[Trophy::Admin::Points::Types::SetPointsTotalsRequestTotalsItem] }, optional: false, nullable: false

          field :notify, -> { Internal::Types::Boolean }, optional: true, nullable: false
        end
      end
    end
  end
end
