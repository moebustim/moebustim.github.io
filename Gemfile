source "https://rubygems.org"

# GitHub Pages compatible gems
gem "github-pages", group: :jekyll_plugins

# Additional plugins
gem "jekyll-sitemap" 
gem "jekyll-seo-tag"

# Minimum patched versions for dependencies used by the build tools.
gem "uri", ">= 1.0.4"
gem "rexml", ">= 3.4.2"
gem "nokogiri", ">= 1.19.4", "< 2.0"

# Required by the current Faraday stack used by GitHub Pages dependencies.
gem "faraday-retry"

# Windows and JRuby does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: [:windows, :jruby]

# Performance-booster for watching directories on Windows
gem "wdm", ">= 0.1.0" if Gem.win_platform?
