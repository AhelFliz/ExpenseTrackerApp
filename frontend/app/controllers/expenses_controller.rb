class ExpensesController < ApplicationController

  def index
    response = api_service.get_expenses
    if response.success?
      @expenses = convert_response_to_json(response)
    else
      @expenses = []
      flash[:alert] = "Error fetching expenses"
    end
  end

  def show
    response = api_service.get_expense(params[:id])
    if response.success?
      @expense = convert_response_to_json(response)
    else
      redirect_to expenses_path, alert: "Expense not found"
    end
  end

  def new
    @expense = {}
  end

  def create
    response = api_service.create_expenses(expense_params)
    if response.success?
      redirect_to expenses_path, notice: "Expense created successfully"
    else
      render :new
    end
  end

  def edit
    response = api_service.get_expense(params[:id])
    if response.success?
      @expense = convert_response_to_json(response)
    else
      redirect_to expenses_path, alert: "Expense not found"
    end
    @expense
  end

  def update
    response = api_service.update_expenses(params[:id], expense_params)
    if response.success?
      redirect_to expenses_path, notice: "Expense updated successfully"
    else
      render :edit
    end
  end

  def destroy
  end

  private

  def convert_response_to_json(response)
    JSON.parse(response.body, symbolize_names: true)
  end

  def expense_params
    params.require(:expense).permit(:description, :amount, :date, :category)
  end
end
