module ApiAuthenticatable
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_with_api_key!
  end

  private

  def authenticate_with_api_key!
    @current_user = User.find_by(api_key: request.headers["Authorization"]&.split(" ")&.last)

    render json: { error: "Unauthorized" }, status: :unauthorized unless @current_user
  end

  def current_user
    @current_user
  end
end
