# frozen_string_literal: true

source 'https://rubygems.org'

# Specify your gem's dependencies in rggen-verald.gemspec
gemspec

root = ENV['RGGEN_ROOT'] || File.expand_path('..', __dir__)
gemfile = File.join(root, 'rggen-devtools', 'Gemfile')
eval_gemfile(gemfile)

gem_rggen 'rggen/rggen-core'
gem_rggen 'rggen/rggen-default-register-map'

for_ci do
  gem_bundled 'racc'
end
