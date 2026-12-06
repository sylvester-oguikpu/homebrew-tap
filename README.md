# Sylvester-oguikpu Tap

## How do I install packages?

```
brew tap sylvester-oguikpu/tap
brew trust sylvester-oguikpu/tap
brew install <package>
```

Recent Homebrew versions only load formulae from taps you have trusted, which is what `brew trust` does.

## Formulae

- [pdf-readaloud](https://github.com/sylvester-oguikpu/pdf-readaloud): read the PDF open in macOS Preview aloud,
  from the page you're on.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "sylvester-oguikpu/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
