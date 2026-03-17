require "test_helper"

class TransactionTest < ActiveSupport::TestCase
  setup do
    @user = users(:one)
    @transaction = transactions(:one)
  end

  test "should be valid with valid attributes" do
    transaction = Transaction.new(
      user_id: @user.id,
      amount: 100.50,
      description: "Test transaction",
      transaction_type: "income"
    )
    assert transaction.valid?
  end

  test "amount should be present" do
    @transaction.amount = nil
    assert_not @transaction.valid?
  end

  test "amount should be greater than 0" do
    @transaction.amount = 0
    assert_not @transaction.valid?
    @transaction.amount = -10
    assert_not @transaction.valid?
  end

  test "description should be present" do
    @transaction.description = ""
    assert_not @transaction.valid?
  end

  test "transaction_type should be present" do
    @transaction.transaction_type = nil
    assert_not @transaction.valid?
  end

  test "transaction_type should be income or expense" do
    @transaction.transaction_type = "invalid"
    assert_not @transaction.valid?
    @transaction.transaction_type = "income"
    assert @transaction.valid?
    @transaction.transaction_type = "expense"
    assert @transaction.valid?
  end

  test "should belong to user" do
    assert_respond_to @transaction, :user
    assert_equal @user, @transaction.user
  end

  test "transaction should be destroyed if user is destroyed" do
    transaction_id = @transaction.id
    @user.destroy
    assert_raises(ActiveRecord::RecordNotFound) do
      Transaction.find(transaction_id)
    end
  end
end
