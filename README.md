# Odin Build

Odin doesn't have a package manager for a good reason.

"Not everything needs to be automated, especially hell" - Ginger Bill

But there are some parts to it that are not hell and this project is a
**template repo** with automations you might frequently need in your projects.
Some rules that are crucial:

* **You own the sources**

  Despite the automations, all dependencies are still checked into VCS. Anyone
  who checks out this project should be already having everything they need to
  build it.

* **You don't fight the compiler**

  Some other projects that try to solve that problem require from you additional
  configuration and make you not using Odin compiler itself for working with
  project. With that solution you use `odin build`, `odin run` and other stuff
  as usual.

* **There is no tooling to update**

  You should only update when you know why and what exactly needs to be updated.
  This project doesn't automate updating dependencies.

## Start using

Just clone that repo and start working on a new project. Or take parts that
you need into an existing one.

## Examples

- Hello World (This repo itself)
- [Dependencies](https://github.com/y9san9/ob-deps)
- [Custom Build Dependencies](https://github.com/y9san9/ob-custom-build)

# Policies

Some practices that are usually considered bad is what makes scripting possible
and enjoyable in Odin. Specifically:

* Ob leaks memory. Don't think about allocators, it's all going to heap and is
  never cleaned up. You can free _some_ stuff that is memory-heavy, but most
  of the functions just leak and that's it.

* Ob panics if something goes wrong. There are `try_` counterparts, but by
  default you will not be required to handle errors.
