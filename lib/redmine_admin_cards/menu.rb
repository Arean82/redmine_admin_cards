# frozen_string_literal: true

module RedmineAdminCards
  # Shared helper for collecting, grouping, and resolving Redmine admin menu items.
  module Menu
    class << self
      def flattened_items(user = User.current)
        cache_key = :"redmine_admin_cards_menu_#{user&.id || 'anon'}"
        return Thread.current[cache_key] if Thread.current[cache_key]

        items = []
        collect = lambda do |node|
          if node.allowed?(user, nil)
            items << node if node.url.present?
            node.children.each { |child| collect.call(child) }
            node.child_menus&.call(nil)&.each { |child| collect.call(child) }
          end
        end
        Redmine::MenuManager.items(:admin_menu).children.each { |node| collect.call(node) }
        Thread.current[cache_key] = items
      end

      def clear_cache!
        Thread.current.keys.each do |key|
          Thread.current[key] = nil if key.to_s.start_with?('redmine_admin_cards_menu_')
        end
      end

      def grouped_items(user = User.current)
        grouped = Hash.new { |hash, key| hash[key] = [] }
        flattened_items(user).each do |item|
          grouped[Config.group_for(item.name)] << item
        end

        ordered_groups = Config.all_groups
        ordered_groups.map { |group| [group, grouped[group]] }.reject { |_, group_items| group_items.empty? }
      end

      def resolve_url(item, context)
        url = item.url.is_a?(Proc) ? item.url.call(nil) : item.url
        if url.is_a?(Symbol)
          begin
            url = context.send(url)
          rescue NoMethodError
            url = nil
          end
        end
        url
      end
    end
  end
end
