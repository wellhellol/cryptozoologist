# `Cryptozoologist.state`

| It... | does this |
| -- | -- |
| Returns | String |
| Respects config? | Exclusions only: animals and colors |
| Arguments | 3 (all optional): state name, replacement, position |

## Description

The `Cryptozoologist.state` method will return a string containing a state from the US, mashed together with an animal, a color, or an item of clothing.

This method will return either one or multiple words in a single string.

## Arguments

- **State name** (string): the state to change. Picked at random if you leave it out.
- **Replacement** (string, or array of symbols): the exact word to use, or the dictionaries to pick one from (`:animals`, `:clothing`, and `:colors`). If none of those dictionaries has a matching word, you'll get an animal.
- **Position** (integer, starting at 0): the letter to replace in a one-word state, or the word to replace in a two-word state. Negative numbers count back from the end.

You'll get an `ArgumentError` if the position is outside the name, or if no word starts with the letter you asked for.

## Example

```ruby
Cryptozoologist.state # => Californiguana
Cryptozoologist.state # => Wiscouterwear
Cryptozoologist.state # => Newt Hampshire

Cryptozoologist.state("Oregon", "Rat", 1) # => Orategon
```
