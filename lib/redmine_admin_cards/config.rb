# frozen_string_literal: true

module RedmineAdminCards
  # Central access to the plugin settings with server-side coercion of enum
  # values, so invalid stored values can never break rendering.
  module Config
    VIEW_MODES = %w[grouped cards default].freeze
    THEMES = %w[auto light dark].freeze
    GROUPS = %i[core configuration plugins system].freeze

    # Default category for every core Redmine admin menu item. Any menu item
    # that is not listed here (for example plugin-provided items) falls back to
    # :plugins. This map can be extended at runtime through the
    # "group_overrides" setting.
    DEFAULT_GROUP_MAP = {
      projects: :core,
      users: :core,
      groups: :core,
      roles: :core,
      trackers: :configuration,
      issue_statuses: :configuration,
      workflows: :configuration,
      custom_fields: :configuration,
      enumerations: :configuration,
      settings: :configuration,
      ldap_authentication: :configuration,
      applications: :configuration,
      webhooks: :configuration,
      plugins: :system,
      info: :system
    }.freeze

    GROUP_LABELS = {
      core: :label_admin_cards_group_core,
      configuration: :label_admin_cards_group_configuration,
      plugins: :label_admin_cards_group_plugins,
      system: :label_admin_cards_group_system
    }.freeze

    class << self
      def settings
        Setting.plugin_redmine_admin_cards || {}
      end

      def view_mode
        mode = settings['view_mode'].to_s
        VIEW_MODES.include?(mode) ? mode : 'grouped'
      end

      def theme_mode
        theme = settings['theme_mode'].to_s
        THEMES.include?(theme) ? theme : 'auto'
      end

      def show_counts?
        settings['show_counts'].to_s == '1'
      end

      def search_shortcut?
        settings['search_shortcut'].to_s == '1'
      end

      def plugins_toolbar?
        settings['plugins_toolbar'].to_s != '0'
      end

      # Returns the category symbol for a menu item name, honouring the
      # user-supplied overrides before the default map.
      def group_for(item_name)
        name = item_name.to_sym
        group_overrides[name] || DEFAULT_GROUP_MAP[name] || :plugins
      end

      # Parses the "group_overrides" setting. The parsed result is cached by the
      # raw setting value, so repeated lookups during one page render do not
      # re-parse the same text, while a changed setting is picked up immediately.
      def group_overrides
        raw = settings['group_overrides'].to_s
        return @group_overrides if defined?(@group_overrides) && @group_overrides_source == raw

        @group_overrides_source = raw
        @group_overrides = parse_group_overrides(raw)
      end

      private

      # Each non-empty, non-comment line is expected to contain
      # "<menu_item> <group>", for example:
      #   webhooks core
      # Malformed lines and unknown group names are ignored.
      def parse_group_overrides(raw)
        overrides = {}
        raw.split("\n").each do |line|
          parts = line.strip.split
          next if parts.length < 2
          next if parts[0].start_with?('#')

          group = parts[1].to_sym
          next unless GROUPS.include?(group)

          overrides[parts[0].to_sym] = group
        end
        overrides
      end
    end
  end
end
