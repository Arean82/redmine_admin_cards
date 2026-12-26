# frozen_string_literal: true

require_relative '../test_helper'

class AdminCardsConfigTest < ActiveSupport::TestCase
  def with_plugin_settings(settings, &)
    with_settings(plugin_redmine_admin_cards: settings, &)
  end

  def test_view_mode_falls_back_to_grouped_for_invalid_value
    with_plugin_settings('view_mode' => 'bogus') do
      assert_equal 'grouped', RedmineAdminCards::Config.view_mode
    end
  end

  def test_sidebar_mode_falls_back_to_default_for_invalid_value
    with_plugin_settings('sidebar_mode' => 'bogus') do
      assert_equal 'default', RedmineAdminCards::Config.sidebar_mode
    end
  end

  def test_sidebar_mode_returns_grouped_when_configured
    with_plugin_settings('sidebar_mode' => 'grouped') do
      assert_equal 'grouped', RedmineAdminCards::Config.sidebar_mode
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

  def test_group_overrides_allow_custom_groups
    with_plugin_settings('group_overrides' => "webhooks custom_ops\n") do
      assert_equal :custom_ops, RedmineAdminCards::Config.group_for(:webhooks)
      assert_includes RedmineAdminCards::Config.all_groups, :custom_ops
    end
  end

  def test_invalid_group_override_lines_are_reported
    with_plugin_settings('group_overrides' => "webhooks_only\n# comment\nusers core\n") do
      invalid = RedmineAdminCards::Config.invalid_group_override_lines
      assert_equal 1, invalid.length
      assert_equal 'webhooks_only', invalid.first[:text]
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
