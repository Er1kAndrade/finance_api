require "test_helper"

class AuthControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "should register new user with valid params" do
    assert_difference("User.count") do
      post "/auth/register", params: {
        user: {
          name: "New User",
          email: "newuser@example.com",
          password: "password123"
        }
      }
    end
    assert_response :created
    assert_match "User registered successfully", response.body
  end

  test "should not register with invalid email" do
    assert_no_difference("User.count") do
      post "/auth/register", params: {
        user: {
          name: "New User",
          email: @user.email,
          password: "password123"
        }
      }
    end
    assert_response :unprocessable_entity
  end

  test "should login with valid credentials" do
    post "/auth/login", params: {
      email: @user.email,
      password: "password"
    }
    assert_response :ok
    assert_match "Login successful", response.body
    assert_includes response.body, "token"
  end

  test "should not login with invalid password" do
    post "/auth/login", params: {
      email: @user.email,
      password: "wrongpassword"
    }
    assert_response :unauthorized
    assert_match "Invalid email or password", response.body
  end

  test "should not login with non-existent email" do
    post "/auth/login", params: {
      email: "nonexistent@example.com",
      password: "password"
    }
    assert_response :unauthorized
  end
end
