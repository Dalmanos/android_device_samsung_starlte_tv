This fork of the unofficial Lineage OS 24 repo from ExyHyperBrick aims at reproducing the approach of [Lanchon's Oneplus phone to TV Stick mod](https://github.com/Lanchon/LOS_ATV_android_device_oneplus_instantnoodlep_tv).
I heavily rely on GitHub Copilot coauthoring to quickly test this idea for my Samsung S9.
I integrated microG for google services.

This is not actively maintained but rather an experiment to see if it actually works also for the S9.
You can find my latest compile in the [releases page](https://github.com/Dalmanos/android_device_samsung_starlte_tv/releases)

**Install:**

Follow instructions of the [xda thread](https://xdaforums.com/t/rom-s9-s9-note9-unofficial-lineageos-24-0-volte-vowifi-ota-14-09-2026.4763471/) for the phone version of LOS 24, but using the files of this tv version of the release page instead.
Skip mindthegapps, as microg is already integrated in this build.
If you are unsure, try to follow the xda thread exactly first, until you get the phone version from there to boot. Then install this tv version, doing a clean install (i.e. wiping data etc.).

**In order to compile:**

- setup LOS 24 sources, see wiki from LineageOS

.repo/local_manifests:
- Add [microg manifest](https://github.com/lineageos4microg/android_vendor_partner_gms) 
- Modify LOS 24 manifest (roomservice.xml) according to ExyHyperBrick and apply patches if necessary.
- Add manifest for this build, starlte_tv.xml:

```
<manifest>
  <project name="Dalmanos/android_device_samsung_starlte_tv"
           path="device/samsung/starlte_tv"
           remote="github"
           revision="lineage-24.0" />
  <project name="Lanchon/LOS_ATV_android_frameworks_opt_externaldisplayonly"
           path="frameworks/opt/externaldisplayonly"
           remote="github"
           revision="external-display-only" />
</manifest>
```
- `repo sync`
- Apply patch from Lanchon for the external display only function
- Comment out the line `include device/lineage/sepolicy/libion/sepolicy.mk` in device/samsung/exynos9810-common/BoardConfigCommon.mk
- The above 2 patches need to be reapplied after every `repo sync`

- source build/envsetup.sh, breakfast starlte_tv, mka bacon (I peaked at around 75GB of RAM+swap)
- For user instead of debug release: replace `breakfast` command with `lunch lineage_starlte_tv aosp_current user`   (for me aosp_current points at `cp2a`)

**Known Bugs:**
- Display is rotated wrongly on smartphone (Lanchon has fix for that)
- Sometimes there is problems with the connected usb hub (I add a remote with usb)
- Sometimes audio does not route to external display, unplug plug needed
- I didn't manage to connect my google account in microG services, stuck on connecting to google servers

**Acknowledgements:**
- Thanks to @Lanchon for the phone to tv mod
- Thanks to @ExyHyperBrick and all the contributers for the unofficial LOS 24 build
- Thanks to all people providing Lineage OS, AOSP, Linux and so on
