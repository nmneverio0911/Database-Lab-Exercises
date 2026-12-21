
require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end

# Workaround for Capybara 3.40.0 with Chrome 158 and newer.
# Chrome no longer accepts "*" as an origin when clearing browser storage.
module ClearStorageWithoutWildcardOrigin
  private

  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    types = params[:storageTypes].to_s.split(",")

    super("Network.clearBrowserCookies") if types.delete("cookies")

    origin = Capybara.current_session.server&.base_url

    if origin && types.any?
      super(cmd, params.merge(origin: origin, storageTypes: types.join(",")))
    end
  end
end

require "capybara/selenium/driver"
require "capybara/selenium/driver_specializations/chrome_driver"

Capybara::Selenium::Driver::ChromeDriver.prepend(ClearStorageWithoutWildcardOrigin)
