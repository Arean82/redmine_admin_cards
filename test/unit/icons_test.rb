# frozen_string_literal: true

require_relative '../test_helper'

class AdminCardsIconsTest < ActiveSupport::TestCase
  def test_sprite_name_is_extracted_from_a_legacy_class
    assert_equal 'projects', RedmineAdminCards::Icons.sprite_name_for('icon icon-projects projects')
  end

  def test_sprite_name_is_nil_without_a_legacy_class
    assert_nil RedmineAdminCards::Icons.sprite_name_for('icon projects')
    assert_nil RedmineAdminCards::Icons.sprite_name_for(nil)
  end

  def test_core_icon_detects_symbols_in_the_sprite
    assert RedmineAdminCards::Icons.core_icon?('projects')
    refute RedmineAdminCards::Icons.core_icon?('definitely-not-an-icon')
  end

  def test_plugin_icon_returns_false_for_an_unknown_plugin
    refute RedmineAdminCards::Icons.plugin_icon?('no_such_plugin', 'projects')
  end
end
