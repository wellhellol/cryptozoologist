# coding: utf-8
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'cryptozoologist/version'

Gem::Specification.new do |spec|
  spec.name = "cryptozoologist"
  spec.version = Cryptozoologist::VERSION
  spec.authors = ["Liz Abinante"]
  spec.email = ["me@liz.codes"]

  spec.summary = "Generates random strings from animal, clothing item, and color pairings."
  spec.description = "Cryptozoologist generates random strings from animal, clothing item, and color pairings. It's fun and silly, because who doesn't want an orange sloth turtleneck?"
  spec.homepage = "https://github.com/wellhellol/cryptozoologist"
  spec.license = "MIT"

  spec.metadata = {
    "source_code_uri" => "#{spec.homepage}/tree/master",
    "changelog_uri" => "#{spec.homepage}/blob/master/CHANGELOG.md",
    "bug_tracker_uri" => "#{spec.homepage}/issues",
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir["CODE_OF_CONDUCT.md", "CHANGELOG.md", "LICENSE.txt", "README.md", "lib/**/*.rb"]
  spec.require_paths = ["lib"]
  spec.required_ruby_version = ">= 3.3"
end
