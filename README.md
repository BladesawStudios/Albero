# Albero

*Albero* is Italian for tree, and for the shaft a saw blade spins on.

Every Bladesaw library checked out once, side by side in `libs/`. A commit here is one set of library versions used together.

## Using it in an app

Add it once:

```sh
git submodule add https://github.com/BladesawStudios/Albero vendor/albero
```

After cloning the app, run these two commands:

```sh
git submodule update --init vendor/albero
git -C vendor/albero submodule update --init
```

Do not use `--recursive`. It also checks out every library's own nested submodules, which nothing here uses.

In the app's `Directory.Build.props`:

```xml
<PropertyGroup>
  <AlberoDir Condition="'$(AlberoDir)' == ''">$(MSBuildThisFileDirectory)vendor\albero</AlberoDir>
</PropertyGroup>
<Import Project="$(AlberoDir)\Albero.props" />
```

Then reference libraries through `$(AlberoLibRoot)`:

```xml
<ProjectReference Include="$(AlberoLibRoot)\SarcSharp\src\SarcSharp\SarcSharp.csproj" />
```

To build against a checkout somewhere else, pass `-p:AlberoDir=C:\path\to\Albero`.

## Updating the libraries

```powershell
.\update.ps1
```

This moves each library to the newest commit on its branch. Build what you care about, then commit the new pins.

`BfresLibrary`, `ShaderLibrary` and `ZstdSharp` are forks. They have no branch in `.gitmodules`, so the script leaves them alone. To move one, check out the commit you want inside it and commit the change here.

## Editing a library

Submodules are checked out without a branch, so switch to one first:

```sh
cd libs/SarcSharp
git switch main
git pull
# edit, commit, push
cd ../..
git add libs/SarcSharp
git commit -m "Update SarcSharp"
```

## Adding a library

```sh
git submodule add -b main https://github.com/BladesawStudios/Name libs/Name
```

If it depends on other libraries, find them through a property that defaults to its own nested submodules, and set that property in `Albero.props`:

```xml
<NameLibRoot Condition="'$(NameLibRoot)' == ''">$(MSBuildThisFileDirectory)..\..\lib</NameLibRoot>
```

A library with its own `Directory.Build.props` also has to import `Albero.props` there, or it will not see these settings:

```xml
<PropertyGroup>
  <AlberoProps>$([MSBuild]::GetPathOfFileAbove('Albero.props', '$(MSBuildThisFileDirectory)'))</AlberoProps>
</PropertyGroup>
<Import Project="$(AlberoProps)" Condition="'$(AlberoProps)' != ''" />
```
