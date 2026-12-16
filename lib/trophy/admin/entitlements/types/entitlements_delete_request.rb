# frozen_string_literal: true

module Trophy
  module Admin
    module Entitlements
      module Types
        class EntitlementsDeleteRequest < Internal::Types::Model
          field :ids, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
