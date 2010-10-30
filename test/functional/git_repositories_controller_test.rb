require 'test_helper'

class GitRepositoriesControllerTest < ActionController::TestCase
  setup do
    @git_repository = git_repositories(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:git_repositories)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create git_repository" do
    assert_difference('GitRepository.count') do
      post :create, :git_repository => @git_repository.attributes
    end

    assert_redirected_to git_repository_path(assigns(:git_repository))
  end

  test "should show git_repository" do
    get :show, :id => @git_repository.to_param
    assert_response :success
  end

  test "should get edit" do
    get :edit, :id => @git_repository.to_param
    assert_response :success
  end

  test "should update git_repository" do
    put :update, :id => @git_repository.to_param, :git_repository => @git_repository.attributes
    assert_redirected_to git_repository_path(assigns(:git_repository))
  end

  test "should destroy git_repository" do
    assert_difference('GitRepository.count', -1) do
      delete :destroy, :id => @git_repository.to_param
    end

    assert_redirected_to git_repositories_path
  end
end
