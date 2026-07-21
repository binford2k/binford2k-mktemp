Puppet::Functions.create_function(:'mktemp::dir') do
  require 'tempdir'

  dispatch :create do
    param 'String', :key
  end

  def create(key)
    @mktemp ||= { :file=>{}, :dir=>{} }
    @mktemp[:dir][key] ||= Tempdir.new(key)

    return @mktemp[:dir][key].path
  end
end

