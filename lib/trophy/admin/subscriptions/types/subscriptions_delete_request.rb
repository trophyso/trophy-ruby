# frozen_string_literal: true

module Trophy
  module Admin
    module Subscriptions
      module Types
        class SubscriptionsDeleteRequest < Internal::Types::Model
          field :ids, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
