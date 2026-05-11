class User < ApplicationRecord
  has_many :posts
  has_many :invitations, dependent: :destroy

  validates :referral_code, uniqueness: true, allow_nil: true

  before_save :generate_referral_code, if: -> { referral_code.nil? }
  before_save :sync_to_mailchimp

  def invite(email)
    invitations.create!(email: email)
    MarketingMailer.invitation(self, email).deliver_now
  end

  private

  def generate_referral_code
    self.referral_code = SecureRandom.alphanumeric(8).upcase
  end

  def sync_to_mailchimp
    Mailchimp::Subscribers.upsert(
      email: email,
      merge_fields: { referral_code: referral_code }
    )
  end
end
