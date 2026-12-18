module HasExperiences
  def experienced!(key, toggle = true)
    experiences[key.to_s] = toggle
    save
  end
end
