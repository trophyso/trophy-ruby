# frozen_string_literal: true

module Trophy
  module Admin
    module Plans
      module Types
        class PlansDeleteRequest < Internal::Types::Model
          field :ids, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
