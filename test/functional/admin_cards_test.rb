# frozen_string_literal: true

require_relative '../test_helper'

class AdminCardsTest < Redmine::ControllerTest
  tests AdminController
  fixtures :users, :projects

  def setup
    @request.session[:user_id] = 1
  end

  def with_plugin_settings(settings, &)
    with_settings(plugin_redmine_admin_cards: settings, &)
  end

  def test_grouped_view_mode_renders_sections_and_cards
    with_plugin_settings(
      'view_mode' => 'grouped', 'show_counts' => '1',
      'search_shortcut' => '1', 'theme_mode' => 'auto'
    ) do
      get :index
      assert_response :success
      assert_select '.admin-cards-section-title', text: 'Core'
      assert_select '.admin-card', minimum: 1
      assert_select '.admin-card-badge', minimum: 1
    end
  end

  def test_grouped_view_mode_categorises_configuration_items
    with_plugin_settings('view_mode' => 'grouped', 'show_counts' => '0') do
      get :index
      assert_select '.admin-cards-section[data-group="configuration"] .admin-card[data-label="trackers"]'
      assert_select '.admin-cards-section[data-group="configuration"] .admin-card[data-label="ldap authentication"]'
      assert_select '.admin-cards-section[data-group="plugins"] .admin-card[data-label="trackers"]', count: 0
      assert_select '.admin-cards-section[data-group="plugins"] .admin-card[data-label="ldap authentication"]', count: 0
    end
  end

  def test_invalid_view_mode_falls_back_to_grouped
    with_plugin_settings('view_mode' => 'bogus') do
      get :index
      assert_response :success
      assert_select '.admin-cards-section-title', text: 'Core'
      assert_select '.admin-card', minimum: 1
    end
  end

  def test_group_overrides_move_menu_items
    with_plugin_settings('view_mode' => 'grouped', 'group_overrides' => "users system\n") do
      get :index
      assert_select '.admin-cards-section[data-group="system"] .admin-card[data-label="users"]'
      assert_select '.admin-cards-section[data-group="core"] .admin-card[data-label="users"]', count: 0
    end
  end

  def test_flat_cards_view_mode_renders_without_section_titles
    with_plugin_settings(
      'view_mode' => 'cards', 'show_counts' => '0',
      'search_shortcut' => '0', 'theme_mode' => 'light'
    ) do
      get :index
      assert_response :success
      assert_select '.admin-cards-section-title', count: 0
      assert_select '.admin-card', minimum: 1
      assert_select '.admin-card-badge', count: 0
    end
  end

  def test_default_view_mode_renders_standard_admin_menu
    with_plugin_settings('view_mode' => 'default') do
      get :index
      assert_response :success
      assert_select '#admin-menu'
      assert_select '.admin-cards-grid', count: 0
    end
  end

  def test_index_renders_no_data_prompt_when_configuration_missing
    Redmine::DefaultData::Loader.stubs(:no_data?).returns(true)
    with_plugin_settings('view_mode' => 'grouped') do
      get :index
      assert_response :success
      assert_select '.nodata'
    end
  end

  def test_plugins_toolbar_mount_point_is_rendered
    with_plugin_settings('plugins_toolbar' => '1') do
      get :plugins
      assert_response :success
      assert_select '#ac-plugins-toolbar'
    end
  end

  def test_plugins_toolbar_mount_point_hidden_when_disabled
    with_plugin_settings('plugins_toolbar' => '0') do
      get :plugins
      assert_response :success
      assert_select '#ac-plugins-toolbar', count: 0
    end
  end

  def test_nested_admin_menu_items_are_rendered
    Redmine::MenuManager.map :admin_menu do |menu|
      menu.push :admin_cards_test_parent, nil, caption: 'Test parent'
      menu.push :admin_cards_test_child, '/admin/test-child', caption: 'Test child', parent: :admin_cards_test_parent
    end

    with_plugin_settings('view_mode' => 'cards') do
      get :index
      assert_response :success
      assert_select '.admin-card[href="/admin/test-child"]'
      assert_select '.admin-card[href="#"]', count: 0
    end
  ensure
    Redmine::MenuManager.map :admin_menu do |menu|
      menu.delete :admin_cards_test_child
      menu.delete :admin_cards_test_parent
    end
  end

  def test_empty_state_and_result_count_are_rendered
    with_plugin_settings('view_mode' => 'cards') do
      get :index
      assert_response :success
      assert_select '#admin-cards-empty', text: I18n.t(:text_admin_cards_no_results)
      assert_select '#admin-cards-count'
      assert_select '.admin-cards-root[data-count-template=?]', I18n.t(:text_admin_cards_showing_items)
    end
  end

  def test_grouped_sidebar_mode_renders_groups
    with_plugin_settings('view_mode' => 'default', 'sidebar_mode' => 'grouped') do
      get :index
      assert_response :success
      assert_select '#admin-menu .admin-sidebar-group[data-group="core"] .admin-sidebar-group-title', text: 'Core'
      assert_select '#admin-menu .admin-sidebar-group[data-group="configuration"]'
      assert_select '#admin-menu .admin-sidebar-group[data-group="system"]'
    end
  end

  def test_default_sidebar_mode_renders_standard_menu
    with_plugin_settings('view_mode' => 'default', 'sidebar_mode' => 'default') do
      get :index
      assert_response :success
      assert_select '#admin-menu'
      assert_select '#admin-menu .admin-sidebar-group', count: 0
    end
  end
end
