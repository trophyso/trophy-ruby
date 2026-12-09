# frozen_string_literal: true

module Trophy
  module Admin
    module Subscriptions
      module Types
        class SubscriptionsListRequest < Internal::Types::Model
          field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

          field :limit, -> { Integer }, optional: true, nullable: false

          field :skip, -> { Integer }, optional: true, nullable: false
        end
      end
    end
  end
end
