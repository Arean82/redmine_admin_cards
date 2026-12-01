require File.expand_path('../../../../test/test_helper', __FILE__)

class AdminCardsTest < Redmine::ControllerTest
  tests AdminController
  fixtures :users, :projects

  def setup
    @request.session[:user_id] = 1
  end

  def test_grouped_view_mode_renders_sections_and_cards
    with_settings plugin_redmine_admin_cards: {
      'view_mode' => 'grouped', 'show_counts' => '1', 'search_shortcut' => '1', 'theme_mode' => 'auto'
    } do
      get :index
      assert_response :success
      assert_select '.admin-cards-section-title', text: 'Core'
      assert_select '.admin-card', minimum: 1
      assert_select '.admin-card-badge', minimum: 1
    end
  end

  def test_flat_cards_view_mode_renders_without_section_titles
    with_settings plugin_redmine_admin_cards: {
      'view_mode' => 'cards', 'show_counts' => '0', 'search_shortcut' => '0', 'theme_mode' => 'light'
    } do
      get :index
      assert_response :success
      assert_select '.admin-cards-section-title', count: 0
      assert_select '.admin-card', minimum: 1
      assert_select '.admin-card-badge', count: 0
    end
  end

  def test_default_view_mode_renders_standard_admin_menu
    with_settings plugin_redmine_admin_cards: { 'view_mode' => 'default' } do
      get :index
      assert_response :success
      assert_select '#admin-menu'
      assert_select '.admin-cards-grid', count: 0
    end
  end
end
