require "test_helper"

class InvitationsControllerTest < ActionDispatch::IntegrationTest
  test "creates invitation" do
    user = users(:alice)
    sign_in user
    assert_difference "Invitation.count", 1 do
      post user_invitations_url(user), params: { email: "friend@example.com" }
    end
  end
end
