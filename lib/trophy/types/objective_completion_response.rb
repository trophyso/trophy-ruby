# frozen_string_literal: true

module Trophy
  module Types
    class ObjectiveCompletionResponse < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :completed_at, -> { String }, optional: false, nullable: false, api_name: "completedAt"
    end
  end
end
