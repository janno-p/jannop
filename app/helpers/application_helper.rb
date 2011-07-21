module ApplicationHelper
  def add_ckeditor_include_tag
    content_for(:ckeditor_include_tag) do
      javascript_include_tag(:ckeditor)
    end
  end
  
  def resource_name
    :user
  end
  
  def resource
    @resource ||= User.new
  end
  
  def devise_mapping
    @devise_mapping ||= Devise.mappings[:user]
  end
  
  def devise_error_messages!
  end
end
