class SiteController < ApplicationController
  before_filter :authorize, :except => [ :index, :login ]
  
  def login
    return unless request.post?
    user = User.authenticate(params[:name], params[:password])
    if user
      session[:user_id] = user.id
      uri = session[:original_uri]
      session[:original_uri] = nil
      redirect_to(uri || { :action => :index })
    else
      flash.now[:notice] = "Invalid user/password combination"
    end
  end

  def logout
    session[:user_id] = nil
    flash[:notice] = "Logged out"
    redirect_to(:action => :login)
  end

  def index
    @total_users = User.count
  end

end
