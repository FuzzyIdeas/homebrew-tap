# The Low Tech Guys Homebrew tap

Homebrew casks for every app made by [The Low Tech Guys](https://lowtechguys.com).

```sh
brew install fuzzyideas/tap/cling
```

| Cask | App |
|---|---|
| `barglider` | [Barglider](https://lowtechguys.com/barglider/) |
| `cling` | [Cling](https://lowtechguys.com/cling/) |
| `clop` | [Clop](https://lowtechguys.com/clop/) |
| `crank` | [Crank](https://lowtechguys.com/crank/) |
| `istherenet` | [IsThereNet](https://lowtechguys.com/istherenet/) |
| `keylume` | [Keylume](https://lowtechguys.com/keylume/) |
| `limba` | [Limba](https://lowtechguys.com/limba/) |
| `lunar` | [Lunar](https://lunar.fyi/), the 7.0 betas |
| `meander` | [Meander](https://lowtechguys.com/meander/) |
| `music-decoy` | [Music Decoy](https://lowtechguys.com/musicdecoy/) |
| `muskey` | [Muskey](https://lowtechguys.com/muskey/) |
| `pipiri` | [Pipiri](https://lowtechguys.com/pipiri/) |
| `rcmd` | [rcmd](https://lowtechguys.com/rcmd/) |
| `startupfolder` | [Startup Folder](https://lowtechguys.com/startupfolder/) |
| `studioicc` | [StudioICC](https://lowtechguys.com/studioicc/) |
| `yellowdot` | [Yellow Dot](https://lowtechguys.com/yellowdot/) |
| `zoomhider` | [ZoomHider](https://lowtechguys.com/zoomhider/) |

Apps that come with a command line tool (Cling, Clop, Crank, Keylume, Limba, Lunar, Muskey and rcmd) also get it linked into Homebrew's `bin` folder.

The apps update themselves through Sparkle, so `brew upgrade` leaves them alone unless it runs with `--greedy`. The casks here are updated every hour from each app's update feed. For Lunar, that feed includes the betas of version 7, while `brew install lunar` from Homebrew's main repository keeps the stable version.

To remove an app together with its settings, caches and logs:

```sh
brew uninstall --zap fuzzyideas/tap/cling
```
