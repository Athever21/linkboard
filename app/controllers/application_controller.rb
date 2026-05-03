class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :authenticate_user!
  layout :choose_layout

  private 

  def choose_layout
    devise_controller? ? "auth" : "application"
  end
end
