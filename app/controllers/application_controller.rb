class ApplicationController < ActionController::API
  before_action :authorize_request

  attr_reader :current_user

  private

  def authorize_request
    token = bearer_token
    return render_unauthorized("Missing token") if token.blank?

    decoded = JsonWebToken.decode(token)
    return render_unauthorized("Invalid token") if decoded.nil? || decoded["user_id"].nil?

    @current_user = User.find_by(id: decoded["user_id"])
    return render_unauthorized("User not found") if @current_user.nil?

  rescue JWT::DecodeError, JWT::ExpiredSignature
    render_unauthorized("Invalid or expired token")
  end

  def bearer_token
    header = request.headers["Authorization"]
    return nil if header.blank?

    parts = header.split(" ")
    return nil unless parts.length == 2 && parts[0] == "Bearer"

    parts[1]
  end

  def render_unauthorized(message)
    render json: { error: message }, status: :unauthorized
  end
end