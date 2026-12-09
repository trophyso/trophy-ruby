# frozen_string_literal: true

module Trophy
  module Users
    module Types
      class CompleteObjectiveRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :key, -> { String }, optional: false, nullable: false

        field :completed_at, -> { String }, optional: true, nullable: false, api_name: "completedAt"
      end
    end
  end
end
