build:
	gem install listen
	bundle install
	@echo 'Gravedigger has been built.'

watch:
	@ruby watcher.rb & 
	@echo 'Gravedigger is now detecting changes'
	@echo ''

kill:
	@pkill -f watcher.rb
	@echo 'Killed Gravedigger'

reset:
	@rm .tracked
	@touch .tracked
	@echo 'Gravedigger has been reset.'

track:
	@echo $(file) >> .tracked
	@echo '$(file) is now being tracked'

hide:
	@echo 'Censoring your keys...'
	@ruby gravedigger.rb hide
	@echo 'Done'

show:
	@echo 'Uncensoring your keys...'
	@ruby gravedigger.rb show
	@echo 'Done.'