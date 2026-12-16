# frozen_string_literal: true

module Trophy
  module Admin
    class Client
      # @param client [Trophy::Internal::Http::RawClient]
      # @param base_url [String, nil]
      # @param environment [Hash[Symbol, String], nil]
      #
      # @return [void]
      def initialize(client:, base_url: nil, environment: nil)
        @client = client
        @base_url = base_url
        @environment = environment
      end

      # @return [Trophy::Attributes::Client]
      def attributes
        @attributes ||= Trophy::Admin::Attributes::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Achievements::Client]
      def achievements
        @achievements ||= Trophy::Admin::Achievements::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Rewards::Client]
      def rewards
        @rewards ||= Trophy::Admin::Rewards::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Metrics::Client]
      def metrics
        @metrics ||= Trophy::Admin::Metrics::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Entitlements::Client]
      def entitlements
        @entitlements ||= Trophy::Admin::Entitlements::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Plans::Client]
      def plans
        @plans ||= Trophy::Admin::Plans::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Subscriptions::Client]
      def subscriptions
        @subscriptions ||= Trophy::Admin::Subscriptions::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Leaderboards::Client]
      def leaderboards
        @leaderboards ||= Trophy::Admin::Leaderboards::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Streaks::Client]
      def streaks
        @streaks ||= Trophy::Admin::Streaks::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Settings::Client]
      def settings
        @settings ||= Trophy::Admin::Settings::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::ApplicationApiKeys::Client]
      def application_api_keys
        @application_api_keys ||= Trophy::Admin::ApplicationApiKeys::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Environments::Client]
      def environments
        @environments ||= Trophy::Admin::Environments::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Tenants::Client]
      def tenants
        @tenants ||= Trophy::Admin::Tenants::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Trophy::Points::Client]
      def points
        @points ||= Trophy::Admin::Points::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end
    end
  end
end
