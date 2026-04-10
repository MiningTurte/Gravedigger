require 'json'

def rm_dups
  directories = File.open('.tracked').read.split("\n")
  comb = []
  directories.each { |dir| comb.append(dir) unless comb.include?(dir) }

  comb 
end

mode = ARGV[0]

keys_t = File.open('keys').read.split("\n")
keys = {}
keys_t.each do |ln|
  pc = ln.split('=')
  keys[pc[0].strip] = pc[1].strip
end

if mode == 'hide'
  rm_dups.each do |directory|
    lines = []
    File.open(directory).read.split("\n").each_with_index do |ln, i|
      lines.append(ln)
      keys.each_pair { |name, val| lines[i].gsub!(val, "<#{name}>") if ln.include?(val) }
    end 
    File.open(directory, 'w').write(lines.join("\n"))
  end
elsif mode == 'show'
  rm_dups.each do |directory|
    lines = []
    File.open(directory).read.split("\n").each_with_index do |ln, i|
      lines.append(ln)
      keys.each_pair { |name, val| lines[i].gsub!("<#{name}>", val) if ln.include?("<#{name}>") }
    end 
    File.open(directory, 'w').write(lines.join("\n"))
  end
end
