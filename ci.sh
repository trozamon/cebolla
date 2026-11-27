#!/bin/bash

set -e -x

bundle exec rspec
brakeman
bundler-audit
rubocop
haml-lint app/views
