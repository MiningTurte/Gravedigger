# Gravedigger
A very simple Ruby app to easily and reliably protect your API keys before publishing. 

## Watcher

### Starting watcher
To automatically track what files you are working with, run `make watch`. This will start the watcher in the background. 
> **Note:** Watcher can be a pretty CPU heavy task. If needed, you can specify a specific directory to watch inside of `watcher.rb`. Its default is `.`, which is every file.

### Stopping watcher
Once you are done working and getting ready to publish your app, you can end the watcher with `make kill`.

## Protecting your keys
After your project has been 'mapped' out, you can now easily hide and show your keys. Define your key names and values in the `keys` file. You can also manually track files with `make track file=<your_file>`.

### Censoring / Uncensoring keys
To uncensor every key, just run `make show`. This will put every key value back where it's supposed to be.

Run `make hide` to censor all of your keys. This will replace every key located in any tracked files with their assigned name instead of the raw key.

## Resetting tracked files
To reset the tracked files, simply run `make reset`
