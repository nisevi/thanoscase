[![CI](https://github.com/nisevi/thanoscase/actions/workflows/ci.yml/badge.svg)](https://github.com/nisevi/thanoscase/actions/workflows/ci.yml) [![Gem Version](https://badge.fury.io/rb/thanoscase.svg)](https://badge.fury.io/rb/thanoscase)
[![FOSSA Status](https://app.fossa.com/api/projects/git%2Bgithub.com%2Fnisevi%2Fthanoscase.svg?type=shield)](https://app.fossa.com/projects/git%2Bgithub.com%2Fnisevi%2Fthanoscase?ref=badge_shield)

# Thanoscase

Wipes out your strings from the universe.

## Installation

Requires Ruby 3.3 or newer.

Add it to your Gemfile:

```sh
bundle add thanoscase
```

or install it directly:

```sh
gem install thanoscase
```

## Usage

```ruby
require 'thanoscase'
```

This gem monkey patches the `String` class to add two methods:

```ruby
class String
  def thanoscase!
    return self if empty?

    half_universe = length / 2
    half_universe.times { slice!(rand(length)) }
    self
  end

  def thanoscase
    dup.thanoscase!
  end
end
```

It randomly wipes out half the characters of the string. The survivors keep their original order:

```ruby
"Marvel Universe".thanoscase # "arel Uve"
"Marvel Universe".thanoscase # "rvlUners"
"Marvel Universe".thanoscase # "Marel ie"
```

- With an even number of characters, half of them survive.
  ```ruby
  "1234".thanoscase # "14"
  "1234".thanoscase # "12"
  "1234".thanoscase # "34"
  ```
- With an odd number of characters, half of them plus one survive.
  ```ruby
  "123".thanoscase # "23"
  "123".thanoscase # "12"
  "123".thanoscase # "13"
  ```
- An empty string stays empty.
  ```ruby
  "".thanoscase # ""
  ```
- It counts characters, not bytes, so multibyte strings work as expected.
  ```ruby
  "ñandú🫰".thanoscase # "ñdú"
  ```

### In place

`thanoscase` returns a new string and leaves the original alone. `thanoscase!` modifies the string itself and returns it:

```ruby
str = +"Avengers" # unary plus gives you a mutable copy of the literal
str.thanoscase  # => "Aves"
str             # => "Avengers"
str.thanoscase! # => "vegr"
str             # => "vegr"
```

`thanoscase` works on frozen strings. `thanoscase!` raises `FrozenError` on them, like any other bang method that mutates a string.

### Reproducible snaps

The characters are picked with `Kernel#rand`, so seeding the generator gives you the same result every time:

```ruby
srand(42)
"Marvel Universe".thanoscase # always the same survivors for seed 42
```

## Development

```sh
bundle install
bundle exec rake   # runs the specs and RuboCop
```

See the [CHANGELOG](CHANGELOG.md) for release notes.

To report a vulnerability, see [SECURITY.md](SECURITY.md).

## License

Released under the [MIT License](LICENSE).

[![FOSSA Status](https://app.fossa.com/api/projects/git%2Bgithub.com%2Fnisevi%2Fthanoscase.svg?type=large)](https://app.fossa.com/projects/git%2Bgithub.com%2Fnisevi%2Fthanoscase?ref=badge_large)
