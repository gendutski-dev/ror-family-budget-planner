class SessionsController < ApplicationController
  allow_unauthenticated_access only: [ :new, :create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }
  layout "auth"

  def new
  end

  def create
    session_params = params.require(:session).permit(
      :email,
      :password,
      :remember_me
    )

    user = User.authenticate_by(
      email:    session_params[:email],
      password: session_params[:password]
    )

    if user
      start_new_session_for user, remember_me: session_params[:remember_me]
      redirect_to after_authentication_url
    else
      redirect_to new_session_path, alert: "Invalid email or password. Please check your details and try again."
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_path
  end
end
