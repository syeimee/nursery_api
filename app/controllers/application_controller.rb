class ApplicationController < ActionController::API
  before_action :authenticate_token

  private

  def authenticate_token
    token = request.headers["Authorization"]&.split(" ")&.last
    unless token && ActiveSupport::SecurityUtils.secure_compare(token, ENV.fetch("API_TOKEN"))
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end
end
