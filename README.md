# My gentoo overlay (stolen /j)
Check out [zugaina](https://gpo.zugaina.org) to search for ebuilds from all official overlays!

Personal overlay with ebuilds that I use that probably won't be updated in a good while, or are only available as 9999.
I will also consider maintaining projects that aren't in any "official" repo/overlay.

I also provide profiles for hardened desktop and selinux desktop

# List of ebuilds

i can't figure out how to do the dependency tarball for navidrome so just disable network-sandbox with a portage/env/blah file

```
app-pda/idevicerestore-9999::nbsd
app-pda/libideviceactivation-9999::nbsd
dev-python/elevate-0.1.3::oiledmachine-repository, slightly revised by me
x11-apps/ocs-url-9999::rion, fixed by me
x11-libs/bamf-9999::edgets
x11-misc/lightdm-slick-greeter-1.5.1::fem-overlay
x11-misc/lightdm-slick-greeter-2.2.7::nbsd and onward
x11-misc/plank-reloaded-9999::nbsd
x11-misc/plank-reloaded-0.11.167::nbsd and onward
www-apps/navidrome-0.63.2::nbsd and onward
```
## TODO:
- Add `USE=docs` to `x11-misc/plank-reloaded`
- Create go dependency tarball for `www-apps/navidrome`
- Maybe create versioned ebuilds for those only available as `-9999`
