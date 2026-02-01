# frozen_string_literal: true

require_relative "packwerk_jb/version"
require "packwerk"

module PackwerkJb
  module FactoryExtension
    def for_path(path)
      return @jb_parser ||= Packwerk::Parsers::Ruby.new if path.end_with?(".jb")

      super
    end
  end
end

Packwerk::Parsers::Factory.prepend(PackwerkJb::FactoryExtension)
