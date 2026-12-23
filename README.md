# Unofficial V\OS Stateless Help

The Help page of the unofficial, stateless [Vitruvian (V\OS)](https://github.com/VitruvianOS/Vitruvian) 0.7: how the system is
laid out, apps and bundles, upgrades and rollback, the boot menu, what makes it fast, the CPU level the kernel needs and
what falls back to what, and every command with its flags.

It is one self-contained HTML page, installed as `/system/data/help/index.html`. Open it from the Desktop **V\OS-Stateless-Help** link
(images built from the V\OS sources after 2026-12-20 have the page and the link already; on an installed system add the
bundle and make the link yourself):

```sh
sudo vos-bundle install vos-help_*_all.deb
ln -s /system/data/help/index.html ~/Desktop/V\\OS-Stateless-Help
```

Also in [Ablyss Package Manager](https://github.com/ablyssx74/Ablyss_Package_Manager) (0.2.13 and newer).

`sh package.sh` builds `build/vos-help_<version>_all.deb`.
