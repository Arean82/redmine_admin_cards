# frozen_string_literal: true

module RedmineAdminCards
  class Hooks < Redmine::Hook::ViewListener
    render_on :view_layouts_base_body_bottom, partial: 'admin/plugins_toolbar'
  end
end
