# Albero &mdash; Bladesaw Libraries

*Pronounced **ál·be·ro**, [albero](https://en.wiktionary.org/wiki/albero) being the Italian word for [tree](https://en.wiktionary.org/wiki/tree), and for the shaft a saw blade spins on.*

---

Every Bladesaw library in one place

## Cloning a project that uses it

```sh
git submodule update --init vendor/albero
git -C vendor/albero submodule update --init
```

## Adding it to a project

```sh
git submodule add https://github.com/BladesawStudios/Albero vendor/albero
```

```xml
<!-- Directory.Build.props -->
<PropertyGroup>
  <AlberoDir Condition="'$(AlberoDir)' == ''">$(MSBuildThisFileDirectory)vendor\albero</AlberoDir>
</PropertyGroup>
<Import Project="$(AlberoDir)\Albero.props" />

<!-- .csproj -->
<ProjectReference Include="$(AlberoLibRoot)\SarcSharp\src\SarcSharp\SarcSharp.csproj" />
```

## Updating

`.\update.ps1` bumps the libraries to their latest commits.

Libraries are checked out detached, so `git switch main` inside one before editing it.

---

&copy; Bladesaw Studios. 2026 &mdash; [AGPL-3.0](./license.md)
