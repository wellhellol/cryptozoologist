# Changelog

## 4.0.0

**Important!!** Now requires Ruby 3.3 or higher. If you're on something older, version 3.2.0 still works.

**Breaking changes**

- `Cryptozoologist.state` raises an `ArgumentError` when you ask for a position outside the name, or a letter that no word starts with. It used to crash or hand back nonsense like "Oregonrat".
- excluding every animal dictionary, or every color dictionary, now raises an error when you configure it, instead of crashing later
- `:quantity` is the only dictionary you can include. A few others, like `:states`, used to work by accident.
- `Cryptozoologist::Addresses` and `Cryptozoologist::Cities` moved to `Cryptozoologist::Dictionaries::Addresses` and `Cryptozoologist::Dictionaries::Cities`

**Bug fixes**

- `Cryptozoologist.state` no longer changes the string you pass in, and it accepts frozen strings
- `Cryptozoologist.state` no longer crashes at random on Hawai'i, or when you exclude `:common` animals
- quantity words stick around when you set `order` after `include`
- repeating a dictionary in your `order` no longer squishes two words together
- changing the array you passed to `order` no longer changes your configuration
- no more repeated words in the clothing, first name, and last name dictionaries

## 3.2.0

- executive decision to remove some choice words from the dictionaries

**New features!**

- added a state method - create fun state names like "Californiguana" with `Cryptozoologist.state`
- added a name method - generates an animal name for a person with `Cryptozoologist.full_name`!

## 3.1.0

**New features!**

- added a city method - generate an animal city with `Cryptozoologist.city`!

## 3.0.0

**Important!!** Now requires Ruby 2.3.0 or higher (as of writing, Ruby 2.2 is in security maintenance mode, while 2.3 is in normal maintanance mode).

**New features!**

- now with lorem ipsum generation! `Cryptozoologist.lorem(sentence_count)`
- added a street address method - you too can live at 1290 Sloth Circle! `Cryptozoologist.street_address`

**API Changes**

- configuration is now  _reset_ if you call the `configure` block again after having already called it
- renamed `Cryptozoologist.generate` to `Cryptozoologist.random` (backwards compatible)

**Bug fixes**

- fix a bug where if you included `[:quantity]` words, you would get an extra quantity word for each time you called `generate` (lol this was very amusing)

---

## 2.1.0

- added test coverage
- fix spelling of `delimiter`

## 2.0.1

- specify ruby 2.0.0 or higher requirement (wow, i hope you're not using 1.9.3 still...)

## 2.0.0

- create `Cryptozoologist.generate` method
- remove requirement to create a new instance of a Dictionary (`Cryptozoologist::Dictionary.new`)
- add delimeters! and `delimeter` option
- add quantity! and options to include `quantity`
- add option to change the order of words
- provide new interface for single word lists (ex: `Cryptozoologist::Dictionary.animals`, etc)

---

## 1.3.0

- add `clothing` dictionary
- add `quantity` dictionary

## 1.2.0

- add `colors` dictionary with `:paint` and `:web` options

## 1.1.0

- add `Configuration` options to exclude dictionaries
- bump Ruby to 2.3.1
