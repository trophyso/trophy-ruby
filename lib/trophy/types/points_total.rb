# frozen_string_literal: true

module Trophy
  module Types
    # A user's points total.
    class PointsTotal < Internal::Types::Model
      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

      field :system_id, -> { String }, optional: false, nullable: false, api_name: "systemId"

      field :total, -> { Integer }, optional: false, nullable: false

      field :added, -> { Integer }, optional: false, nullable: false
    end
  end
end
