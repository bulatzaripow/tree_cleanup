# Usage: ruby clean.rb FOLDER [TEXT_TO_REMOVE]

def clean_name(name, text, is_folder)
  ext = is_folder ? "" : File.extname(name)
  base = name.delete_suffix(ext)

  base = base.gsub(text, "") unless text.empty?
  base = base.tr("_", " ").squeeze(" ").strip

  base.empty? ? name : base + ext
end

folder = ARGV[0]
text = ARGV[1] || ""

if folder.nil? || !Dir.exist?(folder)
  puts "Usage: ruby clean.rb FOLDER [TEXT_TO_REMOVE]"
  exit 1
end

# Find everything inside, deepest items first
folder = File.expand_path(folder)
paths = Dir.glob("**/*", base: folder).map { |path| File.join(folder, path) }
paths = paths.sort_by { |path| -path.count("/") }
paths << folder

changes = []
paths.each do |path|
  old_name = File.basename(path)
  new_name = clean_name(old_name, text, File.directory?(path))
  changes << [path, File.join(File.dirname(path), new_name)] if new_name != old_name
end

if changes.empty?
  puts "Nothing to rename."
  exit
end

# Preview
changes.each do |old_path, new_path|
  puts "#{File.basename(old_path)} -> #{File.basename(new_path)}"
end

print "Rename #{changes.size} item(s)? (y/n) "
answer = $stdin.gets.to_s.strip.downcase

unless answer == "y"
  puts "Canseled."
  exit
end

# Rename
changes.each do |old_path, new_path|
  if File.exist?(new_path)
    puts "Skipped, name already exist: #{new_path}"
  else
    File.rename(old_path, new_path)
  end
end

puts "Done."
