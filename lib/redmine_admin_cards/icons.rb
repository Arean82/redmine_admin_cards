# frozen_string_literal: true

module RedmineAdminCards
  # Resolves an icon for an admin menu item on both icon generations:
  # Redmine 6 still ships raster icons rendered through legacy "icon-*" CSS
  # classes, while Redmine 7 removed them in favour of the SVG sprite.
  module Icons
    SPRITE_ID_PREFIX = 'id="icon--'

    class << self
      # Returns the icon name encoded in a legacy "icon-*" CSS class, e.g.
      # "icon icon-projects projects" => "projects".
      def sprite_name_for(css_class)
        return nil if css_class.blank?

        legacy_class = css_class.to_s.split.find { |css| css.start_with?('icon-') }
        legacy_class&.delete_prefix('icon-')
      end

      # Legacy "icon-*" classes only work while Redmine ships the raster icons,
      # which is the case up to and including Redmine 6.
      def legacy_icons_supported?
        Redmine::VERSION::MAJOR < 7
      end

      # Whether the icon is defined in Redmine's own SVG sprite.
      def core_icon?(name)
        return false if name.blank?

        core_sprite_icons.key?(name.to_s)
      end

      # Whether the icon is defined in the SVG sprite shipped by a plugin.
      def plugin_icon?(plugin, name)
        return false if plugin.blank? || name.blank?

        plugin_sprite_icons(plugin).key?(name.to_s)
      end

      private

      def core_sprite_icons
        @core_sprite_icons ||= sprite_ids(Rails.root.join('app/assets/images/icons.svg'))
      end

      def plugin_sprite_icons(plugin)
        @plugin_sprite_icons ||= {}
        @plugin_sprite_icons[plugin.to_s] ||= plugin_sprite_paths(plugin).each_with_object({}) do |path, ids|
          ids.merge!(sprite_ids(path))
        end
      end

      def plugin_sprite_paths(plugin)
        base = Rails.root.join('plugins', plugin.to_s)
        [base.join('assets/images/icons.svg'), base.join('assets/icons.svg')]
      end

      def sprite_ids(path)
        return {} unless File.file?(path)

        File.read(path).split(SPRITE_ID_PREFIX).drop(1).each_with_object({}) do |chunk, ids|
          id = chunk.split('"', 2).first
          ids[id] = true if id.present?
        end
      rescue SystemCallError
        {}
      end
    end
  end
end
