require "test_helper"

class UserTest < ActiveSupport::TestCase
  setup do
    @user = users(:one)
  end

  test "should be valid with valid attributes" do
    user = User.new(name: "Test User", email: "test@example.com", password: "password123")
    assert user.valid?
  end

  test "name should be present" do
    @user.name = ""
    assert_not @user.valid?
  end

  test "email should be present" do
    @user.email = ""
    assert_not @user.valid?
  end

  test "email should be unique" do
    duplicate_user = @user.dup
    @user.save
    assert_not duplicate_user.valid?
  end

  test "password should have minimum length" do
    user = User.new(name: "Test", email: "unique@example.com", password: "123")
    assert_not user.valid?
  end

  test "password should authenticate correctly" do
    user = User.new(name: "Test", email: "auth@example.com", password: "password123")
    user.save
    assert user.authenticate("password123")
    assert_not user.authenticate("wrongpassword")
  end

  test "should have many transactions" do
    assert_respond_to @user, :transactions
  end

  test "dependent destroy should delete user transactions" do
    transaction = @user.transactions.create!(amount: 100, description: "Test", transaction_type: "income")
    transaction_id = transaction.id
    @user.destroy
    assert_raises(ActiveRecord::RecordNotFound) do
      Transaction.find(transaction_id)
    end
  end
end
