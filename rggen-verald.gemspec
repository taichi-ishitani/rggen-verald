# frozen_string_literal: true

require File.expand_path('lib/rggen/verald/version', __dir__)

Gem::Specification.new do |spec|
  spec.name = 'rggen-verald'
  spec.version = RgGen::Verald::VERSION
  spec.authors = ['Taichi Ishitani']
  spec.email = ['rggen@googlegroups.com']

  spec.summary = "rggen-verald-#{RgGen::Verald::VERSION}"
  spec.description = 'Verald register model writer plugin for RgGen'
  spec.homepage = 'https://github.com/taichi-ishitani/rggen-verald'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.2'

  spec.metadata = {
    'bug_tracker_uri' => 'https://github.com/taichi-ishitani/rggen-verald/issues',
    'mailing_list_uri' => 'https://groups.google.com/d/forum/rggen',
    'rubygems_mfa_required' => 'true',
    'source_code_uri' => 'https://github.com/taichi-ishitani/rggen-verald',
    'wiki_uri' => 'https://github.com/rggen/rggen/wiki'
  }

  spec.files =
    `git ls-files lib LICENSE README.md`.split($RS)
  spec.require_paths = ['lib']
end
