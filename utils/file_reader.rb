# FileReader is a static utility class providing functionality regarding files.
class FileReader
  # As this is a static class, make the constructor private
  private_class_method :new

  # For the given absolute path, this method returns the entire file content. If the file could not
  # be read for some reason, nil is returned.
  #
  # Callers do NOT need to deal with any open resources!
  def self.read_file(path)
    File.read(path).chomp
  end
end
