require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @token = JsonWebToken.encode(user_id: @user.id)
    @headers = { "Authorization" => "Bearer #{@token}" }
  end

  test "should get current user with auth" do
    get "/me", headers: @headers
    assert_response :success
    assert_includes response.body, @user.email
  end

  test "should not get current user without auth" do
    get "/me"
    assert_response :unauthorized
  end
end
