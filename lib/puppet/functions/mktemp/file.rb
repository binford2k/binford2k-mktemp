Puppet::Functions.create_function(:'mktemp::file') do
  dispatch :create do
    param 'String', :key
  end

  def create(key)
    @mktemp ||= { :file=>{}, :dir=>{} }
    @mktemp[:file][key] ||= Tempfile.new(key)

    return @mktemp[:file][key].path
  end
end

