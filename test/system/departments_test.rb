require "application_system_test_case"

class DepartmentsTest < ApplicationSystemTestCase
  test "visiting the departments index" do
    visit departments_url

    assert_selector "h1", text: "Departments"
  end
end
