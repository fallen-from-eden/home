# home

This repository stores `stow` packages for dotfile management. Each package of dotfiles only contains files relevant to the overall goal of the package.

To install a singular package, run `stow` with the directory name of the package as an argument: 

```sh
$ stow bash --adopt --target ~
```

To install all of the available packages, run the `Makefile`:

```sh
$ make
```
