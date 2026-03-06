require 'sketchup.rb'
require 'extensions.rb'

module DM_PlaceToGround
  PLUGIN_NAME = 'Place to Ground'.freeze
  PLUGIN_VERSION = '1.0.0'.freeze
  PLUGIN_DESCRIPTION = 'Place selected components and groups on the ground plane (Z=0).'.freeze
  PLUGIN_AUTHOR = 'Daniel'.freeze

  loader = File.join(File.dirname(__FILE__), 'place_to_ground', 'main.rb')

  extension = SketchupExtension.new(PLUGIN_NAME, loader)
  extension.version = PLUGIN_VERSION
  extension.description = PLUGIN_DESCRIPTION
  extension.creator = PLUGIN_AUTHOR
  extension.copyright = "#{Time.now.year}, #{PLUGIN_AUTHOR}"

  Sketchup.register_extension(extension, true)
end
