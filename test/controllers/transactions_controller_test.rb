require "test_helper"

class TransactionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @transaction = transactions(:one)
    @token = JsonWebToken.encode(user_id: @user.id)
    @headers = { "Authorization" => "Bearer #{@token}", "Content-Type" => "application/json" }
  end

  test "should get index of transactions" do
    get "/transactions", headers: @headers
    assert_response :success
  end

  test "should get show transaction" do
    get "/transactions/#{@transaction.id}", headers: @headers
    assert_response :success
  end

  test "should not get transaction without auth" do
    get "/transactions/#{@transaction.id}"
    assert_response :unauthorized
  end

  test "should create transaction with valid params" do
    assert_difference("Transaction.count") do
      post "/transactions", 
        params: {
          transaction: {
            amount: 150.00,
            description: "Test income",
            transaction_type: "income"
          }
        }.to_json,
        headers: @headers
    end
    assert_response :created
  end

  test "should not create transaction without auth" do
    assert_no_difference("Transaction.count") do
      post "/transactions", params: {
        transaction: {
          amount: 150.00,
          description: "Test",
          transaction_type: "income"
        }
      }
    end
    assert_response :unauthorized
  end

  test "should update transaction" do
    patch "/transactions/#{@transaction.id}", 
      params: {
        transaction: {
          description: "Updated description"
        }
      }.to_json, 
      headers: @headers
    assert_response :success
  end

  test "should delete transaction" do
    assert_difference("Transaction.count", -1) do
      delete "/transactions/#{@transaction.id}", headers: @headers
    end
    assert_response :success
  end

  test "should get balance" do
    get "/balance", headers: @headers
    assert_response :success
  end

  test "should not get balance without auth" do
    get "/balance"
    assert_response :unauthorized
  end
end
