module ApplicationHelper
  def add_ckeditor_include_tag
    content_for(:ckeditor_include_tag) do
      javascript_include_tag(:ckeditor)
    end
  end
end
