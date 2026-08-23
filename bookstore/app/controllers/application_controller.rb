class ApplicationController < ActionController::Base
  include CartHelper

  allow_browser versions: :modern
  stale_when_importmap_changes
end
