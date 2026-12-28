$LOAD_PATH.unshift File.expand_path('../../lib', __FILE__)

require 'cryptozoologist'

RSpec.configure do |config|

  # reset configuration before every example
  config.before(:each) do
    Cryptozoologist.reset
  end
end
