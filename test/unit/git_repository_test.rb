require 'test_helper'

class GitRepositoryTest < ActiveSupport::TestCase
  # Replace this with your real tests.
  test "the truth" do
    assert true
  end
  
  test "get repository root" do
    GIT_CONFIG['path'] = '/path/to/repository/root'
    root_path = GitRepository.repository_root
    assert !root_path.nil?
    assert_equal root_path, '/path/to/repository/root'
  end
  
  test "get repository root with ending slash" do
    GIT_CONFIG['path'] = '/path/to/repository/root/'
    root_path = GitRepository.repository_root
    assert !root_path.nil?
    assert_equal root_path, '/path/to/repository/root'
  end
end
