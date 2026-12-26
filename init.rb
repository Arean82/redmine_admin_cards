# frozen_string_literal: true

Redmine::Plugin.register :redmine_admin_cards do
  name 'Redmine Admin Cards'
  author 'Arean Narrayan'
  description 'Replaces the default blank Administration index list with a modern card-grid layout.'
  version '1.2.0'
  requires_redmine version_or_higher: '6.0.0'
  url 'https://github.com/Arean82/redmine_admin_cards'
  author_url 'https://github.com/Arean82'

  settings default: {
    'view_mode' => 'grouped',
    'sidebar_mode' => 'default',
    'sidebar_collapsible' => '1',
    'show_counts' => '1',
    'search_shortcut' => '1',
    'theme_mode' => 'auto',
    'plugins_toolbar' => '1',
    'group_overrides' => ''
  }, partial: 'settings/admin_cards_settings'
end

require_relative 'lib/redmine_admin_cards/config'
require_relative 'lib/redmine_admin_cards/icons'
require_relative 'lib/redmine_admin_cards/menu'
require_relative 'lib/redmine_admin_cards/hooks'
