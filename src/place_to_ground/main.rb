module DM_PlaceToGround

  def self.place_to_ground
    model = Sketchup.active_model
    selection = model.selection

    entities = selection.select { |e|
      e.is_a?(Sketchup::Group) || e.is_a?(Sketchup::ComponentInstance)
    }

    if entities.empty?
      UI.messagebox('Please select at least one group or component.')
      return
    end

    model.start_operation('Place to Ground', true)

    entities.each do |entity|
      bounds = entity.bounds
      z_min = bounds.min.z
      if z_min != 0
        vector = Geom::Vector3d.new(0, 0, -z_min)
        entity.transform!(Geom::Transformation.translation(vector))
      end
    end

    model.commit_operation
  end

  unless file_loaded?(__FILE__)
    menu = UI.menu('Extensions')
    menu.add_item(PLUGIN_NAME) { place_to_ground }
    file_loaded(__FILE__)
  end

end
