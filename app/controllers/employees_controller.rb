class EmployeesController < ApplicationController
  before_action :set_employee, only: %i[show update destroy calculate_salary]

  def index
    render json: Employee.all, status: :ok
  end

  def show
    render json: @employee, status: :ok
  end

  def create
    employee = Employee.new(employee_params)
    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @employee.update(employee_params)
      render json: @employee, status: :ok
    else
      render json: { errors: @employee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @employee.destroy!
    head :no_content
  end

  def calculate_salary
    gross_cents = @employee.salary_cents
    result = SalaryCalculator.new(country: @employee.country, gross_cents: gross_cents).call
    render json: result, status: :ok
  end

  private

  def set_employee
    @employee = Employee.find(params[:id])
  end

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary_cents)
  end
end