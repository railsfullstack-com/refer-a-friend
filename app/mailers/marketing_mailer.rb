class MarketingMailer < ApplicationMailer
  def invitation(user, email)
    @user = user
    @email = email
    mail(to: email, subject: "#{user.name} invited you to join")
  end
end
