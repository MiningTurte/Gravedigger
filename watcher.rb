require 'listen'

listener = Listen.to('.', force_polling: true, latency: 0.5, ignore: /\.tracked$/) do |modified, added, removed|
	pid = ''
	pid = spawn("echo '#{modified[0]}' >> .tracked") unless modified.empty?
	pid = spawn("echo '#{added[0]}' >> .tracked") unless added.empty?
	pid = spawn("echo '#{removed[0]}' >> .tracked") unless removed.empty?

	Process.detach(pid)
end
listener.start
sleep