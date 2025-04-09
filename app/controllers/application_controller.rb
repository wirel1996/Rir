class ApplicationController < ActionController::Base
  before_action :set_browser

  private

  def set_browser
    @browser = Browser.new(request.user_agent)
  end
end
