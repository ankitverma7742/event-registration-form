require "test_helper"

class OtpVerificationsControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get otp_verifications_show_url
    assert_response :success
  end

  test "should get verify" do
    get otp_verifications_verify_url
    assert_response :success
  end
end
