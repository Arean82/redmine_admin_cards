# frozen_string_literal: true

require_relative '../test_helper'

class AdminCardsConfigTest < ActiveSupport::TestCase
  def with_plugin_settings(settings, &block)
    with_settings(plugin_redmine_admin_cards: settings, &block)
  end

  def test_view_mode_falls_back_to_grouped_for_invalid_value
    with_plugin_settings('view_mode' => 'bogus') do
      assert_equal 'grouped', RedmineAdminCards::Config.view_mode
    end
  end

  def test_theme_mode_falls_back_to_auto_for_invalid_value
    with_plugin_settings('theme_mode' => 'neon') do
      assert_equal 'auto', RedmineAdminCards::Config.theme_mode
    end
  end

  def test_group_for_defaults_unknown_items_to_plugins
    with_plugin_settings({}) do
      assert_equal :plugins, RedmineAdminCards::Config.group_for(:some_plugin_item)
    end
  end

  def test_group_overrides_take_precedence
    with_plugin_settings('group_overrides' => "webhooks core\n") do
      assert_equal :core, RedmineAdminCards::Config.group_for(:webhooks)
    end
  end

  def test_group_overrides_ignore_invalid_groups
    with_plugin_settings('group_overrides' => "webhooks nowhere\n") do
      assert_equal :configuration, RedmineAdminCards::Config.group_for(:webhooks)
    end
  end

  def test_group_overrides_are_reloaded_when_the_setting_changes
    with_plugin_settings('group_overrides' => "webhooks core\n") do
      assert_equal :core, RedmineAdminCards::Config.group_for(:webhooks)
    end
    with_plugin_settings('group_overrides' => "webhooks system\n") do
      assert_equal :system, RedmineAdminCards::Config.group_for(:webhooks)
    end
  end
end
