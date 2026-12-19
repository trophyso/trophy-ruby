# frozen_string_literal: true

module Trophy
  module Admin
    module Points
      module Types
        class SetPointsTotalsRequestTotalsItem < Internal::Types::Model
          field :user, -> { Trophy::Types::AdminUpsertedUser }, optional: false, nullable: false

          field :system_id, -> { String }, optional: false, nullable: false, api_name: "systemId"

          field :total, -> { Integer }, optional: false, nullable: false
        end
      end
    end
  end
end
