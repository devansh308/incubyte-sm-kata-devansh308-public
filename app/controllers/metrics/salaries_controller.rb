module Metrics
  class SalariesController < ApplicationController
    def show
      if params[:country].present?
        result = SalaryMetrics.new.by_country(params[:country])
        render json: result, status: :ok
      elsif params[:job_title].present?
        result = SalaryMetrics.new.avg_by_job_title(params[:job_title])
        render json: result, status: :ok
      else
        render json: { error: 'Provide either country or job_title' }, status: :bad_request
      end
    end
  end
end