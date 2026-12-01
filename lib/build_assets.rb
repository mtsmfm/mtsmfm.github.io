# frozen_string_literal: true

# Build stylesheets into .tmp/dist (picked up by middleman's external_pipeline).
#
#   application.css = assets/stylesheets/vendor.css  (Gumby + Font Awesome, precompiled once)
#                   + assets/stylesheets/application.sass (compiled with Dart Sass)
#   highlight.css   = Rouge's GitHub theme
require 'bundler/setup'
require 'fileutils'
require 'rouge'
require 'sass-embedded'

ROOT = File.expand_path('..', __dir__)
OUT = File.join(ROOT, '.tmp/dist/stylesheets')
FileUtils.mkdir_p(OUT)

vendor = File.read(File.join(ROOT, 'assets/stylesheets/vendor.css'))
custom = Sass.compile(File.join(ROOT, 'assets/stylesheets/application.sass')).css
File.write(File.join(OUT, 'application.css'), vendor + "\n" + custom)

File.write(File.join(OUT, 'highlight.css'), Rouge::Themes::Github.render(scope: '.highlight'))
