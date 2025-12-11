require "test_helper"

class EmployeeUpdatesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get employee_updates_index_url
    assert_response :success
  end

  test "should get approve" do
    get employee_updates_approve_url
    assert_response :success
  end

  test "should get reject" do
    get employee_updates_reject_url
    assert_response :success
  end
end
