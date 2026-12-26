# Registers ios/Runner/<lang>.lproj/InfoPlist.strings with the app target.
require 'xcodeproj'
project = Xcodeproj::Project.open('ios/Runner.xcodeproj')
target = project.targets.find { |t| t.name == 'Runner' }
group = project.main_group['Runner']
unless group.children.any? { |c| c.display_name == 'InfoPlist.strings' }
  variants = group.new_variant_group('InfoPlist.strings')
  Dir['ios/Runner/*.lproj/InfoPlist.strings'].sort.each do |path|
    lang = File.basename(File.dirname(path), '.lproj')
    variants.new_file("#{lang}.lproj/InfoPlist.strings").name = lang
    project.root_object.known_regions << lang unless project.root_object.known_regions.include?(lang)
  end
  target.resources_build_phase.add_file_reference(variants)
  project.save
end
