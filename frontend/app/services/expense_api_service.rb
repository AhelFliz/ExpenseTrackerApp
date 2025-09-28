class ExpenseApiService
  include HTTParty
  base_uri ENV["EXPENSE_API_URL"]

  def initialize(token = nil)
    @token = token
    @headers = token ? { "Authorization" => "Bearer #{token}" } : {}
  end

  def login(username, pasword)
    self.class.post("/login",
      body: { username: username, password:pasword }.to_json,
      headers: { "Content-Type" => "application/json"})
  end

  def get_expenses
    self.class.get("/expenses", headers: @headers)
  end

  def get_expense(id)
    self.class.get("/expenses/#{id}", headers: @headers)
  end

  def create_expenses(expense_params)
    self.class.post("/expenses",
      headers: @headers.merge({ "Content-Type" => "application/json"}),
      body: expense_params.to_json)
  end

  def update_expenses(id, expense_params)
    self.class.patch("/expenses/#{id}",
      headers: @headers,
      body: expense_params.to_json)
  end

  def delete_expense(id)
    self.class.delete("/expenses/#{id}", headers: @headers)
  end
end
