# Contributing

Hello, friend! I would love to see a contribution from you to Cryptozoologist, either in the form of code, documentation, or a bug report.

Please note that all contributors are held to the [code of conduct](CODE_OF_CONDUCT.md) for this project.

Let's get down to business!

## Finding things to work on

Look through the [open issues](https://github.com/wellhellol/cryptozoologist/issues). If one of them sounds interesting to you, comment on it and get started!

Have an idea that isn't there yet? Open a new issue using the [new feature template](.github/ISSUE_TEMPLATE/new_feature.md).

## Suggesting new features

If you'd like to suggest a new feature, create a new issue using the [new feature template](.github/ISSUE_TEMPLATE/new_feature.md).

## Adding new features

* If you want to add a new dictionary, you can, but make sure you follow the current namespacing patterns
* All new code should be tested, but I welcome in progress PRs for feedback on your code before you write tests (this is optional!)

## Reporting bugs

Encountered a bug? Oh no! File a bug report using the [bug report template](.github/ISSUE_TEMPLATE/bug_report.md).

## Releasing

I try and release the gem fairly regularly when I add features. Whatever is on master is generally what's available in the most recent version release!

If there are a few new features that need to go out and are all close to being done at the same time, sometimes I will wait to merge multiple branches at once before building and releasing.

Generally, a release works like this:

- a branch, or a few branches, with enough changes to warrant a version bump are merged into master and the tests are passing
- [@wellhellol](https://github.com/wellhellol) builds the gem locally and publishes it to RubyGems
