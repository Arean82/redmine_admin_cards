Redmine::Plugin.register :redmine_admin_cards do
  name 'Redmine Admin Cards'
  author 'Arean Narrayan'
  description 'Replaces the default blank Administration index list with a modern card-grid layout.'
  version '1.0.0'
  requires_redmine version_or_higher: '5.0.0'
  url 'https://github.com/Arean82/redmine_admin_cards'
  author_url 'https://github.com/Arean82'

  settings default: {
    'view_mode'       => 'grouped',
    'show_counts'     => '1',
    'search_shortcut' => '1',
    'theme_mode'      => 'auto'
  }, partial: 'settings/admin_cards_settings'
end
