class InvitationsController < ApplicationController
  before_action :authenticate_user!

  def create
    user = User.find(params[:user_id])
    user.invite(params[:email])
    redirect_to user, notice: "Invitation sent"
  end
end
