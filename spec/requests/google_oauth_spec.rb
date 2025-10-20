require 'rails_helper'

RSpec.describe "Google OAuth", type: :request do
  let(:auth_hash) do
    {
      provider: "google_oauth2",
      uid: "123456789",
      info: { email: "test@example.com" },
      credentials: { token: "abcdefg12345" }
    }
  end

  before do
    OmniAuth.config.test_mode = true
    OmniAuth.config.mock_auth[:google_oauth2] = OmniAuth::AuthHash.new(auth_hash)
  end

  it "creates a new user if they don't exist and logs them in" do
    expect {
      get "/auth/google_oauth2/callback"
    }.to change(User, :count).by(1)

    user = User.last
    expect(user.email).to eq("test@example.com")
    expect(user.google_id).to eq("123456789")
    expect(session[:user_id]).to eq(user.id)
  end

  it "logs in an existing user without creating a new one" do
    existing_user = User.create!(email: "test@example.com", password: "password", google_id: "123456789")

    expect {
      get "/auth/google_oauth2/callback"
    }.not_to change(User, :count)

    expect(session[:user_id]).to eq(existing_user.id)
  end
end
