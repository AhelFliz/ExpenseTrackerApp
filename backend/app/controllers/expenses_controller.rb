class ExpensesController < ApplicationController
  before_action :set_expense, only: %i[show update destroy]

  def index
    if params[:period].present?
      @expenses = current_user.expenses.where(period: params[:period])
    else
    end
    @expenses = current_user.expenses

    render json: @expenses, status: 200
  end

  def show
    render json: @expense, status: 200
  end

  def create
    @expense = current_user.expenses.build(expense_params)
    if @expense.save
      render json: @expense, status: :created
    else
      render json: { errors: @expense.errors.full_message }, status: :unprocessable_entity
    end
  end

  def update
    if @expense.update(expense_params)
      render json: @expense, status: :ok
    else
      render json: { errors: @expense.errors.full_message }, status: :unprocessable_entity
    end
  end

  def destroy
    @expense.destroy
    render json: { message: 'Expense deleted' }, status: :ok
  end

  private

  def set_expense
    @expense = current_user.expenses.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { errors: 'Expense not found' }, status: 404
  end

  def expense_params
    params.require(:expense).permit(:amount, :description, :category, :date, :period)
  end
end
