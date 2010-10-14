class ApplicationController < ActionController::Base
  protect_from_forgery

  before_filter :authorize

protected

  def authorize
    return if User.find_by_id(session[:user_id])
    session[:original_uri] = request.request_uri
    flash[:notice] = "Please log in"
    redirect_to :controller => :site, :action => :login
  end
end
