require "rails_helper"

RSpec.describe "Admin login", type: :request do
  describe "happy path" do
    it "I can log in as an admin and get to my dashboard" do
	    admin = User.create(name: "superuser@awesome-site.com",
                        email: "super_secret_passw0rd",
                        token: "whatever",
                        google_id: "superuser",
                        role: 2)
# require 'pry'; binding.pry
      visit login_path
      fill_in :name, with: admin.name
      fill_in :email, with: admin.email
      click_button 'Log In'

      expect(current_path).to eq(admin_dashboard_path)
    end
  end
  
  describe "as default user" do
    it 'does not allow default user to see admin dashboard index' do
      user = User.create(name: "fern@gully.com",
      email: "password",
      role: 0)
      
      allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(user)
      
      visit admin_dashboard_path
      
      expect(page).to have_content("The page you were looking for doesn't exist.")
    end
  end
end