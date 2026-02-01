# frozen_string_literal: true

require "test_helper"

class PackwerkIntegrationTest < Minitest::Test
  def test_factory_integration
    factory = Packwerk::Parsers::Factory.instance

    parser = factory.for_path("views/show.jb")
    assert_instance_of Packwerk::Parsers::Ruby, parser
  end
end
