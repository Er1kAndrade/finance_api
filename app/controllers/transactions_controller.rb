class TransactionsController < ApplicationController
  def create
    transaction = @current_user.transactions.new(transaction_params)

    if transaction.save
      render json: { message: 'Transaction created successfully', transaction: transaction }, status: :created
    else
      render json: { errors: transaction.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def index
    transactions = @current_user.transactions.order(created_at: :desc)
    render json: transactions, status: :ok
  end

  def show
    transaction = @current_user.transactions.find_by(id: params[:id])

    if transaction
      render json: transaction, status: :ok
    else
      render json: { error: 'Transaction not found' }, status: :not_found
    end
  end

  def update
    transaction = @current_user.transactions.find_by(id: params[:id])

    if transaction
      if transaction.update(transaction_params)
        render json: { message: 'Transaction updated successfully', transaction: transaction }, status: :ok
      else
        render json: { errors: transaction.errors.full_messages }, status: :unprocessable_entity
      end
    else
      render json: { error: 'Transaction not found' }, status: :not_found
    end
  end

  def balance
  transactions = @current_user.transactions

  income = transactions.where(transaction_type: "income").sum(:amount)
  expense = transactions.where(transaction_type: "expense").sum(:amount)

  balance = income - expense

  render json: {
    income: income,
    expense: expense,
    balance: balance
  }, status: :ok
  end

  def destroy
    transaction = @current_user.transactions.find_by(id: params[:id])

    if transaction
      transaction.destroy
      render json: { message: 'Transaction deleted successfully' }, status: :ok
    else
      render json: { error: 'Transaction not found' }, status: :not_found
    end 
  end

  private

  def transaction_params
    params.require(:transaction).permit(:amount, :description, :transaction_type)
  end

end