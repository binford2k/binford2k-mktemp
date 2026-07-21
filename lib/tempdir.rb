class Tempdir
  attr_reader :path

  def initialize(key)
    @path = Dir.mktmpdir(key)
    ObjectSpace.define_finalizer(self, self.class.cleanup(@path))

    @path
  end

  def self.cleanup(path)
    proc { FileUtils.rm_r(path) }
  end
end

