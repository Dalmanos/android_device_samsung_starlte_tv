This fork of the unofficial Lineage OS 24 repo from ExyHyperBrick aims at reproducing the approach of [Lanchon's Oneplus phone to TV Stick mod](https://github.com/Lanchon/LOS_ATV_android_device_oneplus_instantnoodlep_tv).
I heavily rely on GitHub Copilot coauthoring to quickly test this idea for my Samsung S9.

This is not actively maintained but rather an experiment to see if it actually works also for the S9.

**In order to compile:**

- setup LOS 24 sources, see wiki from LineageOS

.repo/local_manifests:
- Add microg manifest 
- Modify LOS 24 manifest (roomservice.xml) according to ExyHyperBrick and apply patches if necessary.
- Apply patch from Lanchon for the external display only function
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

- repo sync, breakfast starlte_tv, mka bacon (I needed around 70GB of RAM+swap)

**Known Bugs:**
- Display is rotated wrongly on smartphone (Lanchon has fix for that)
- Sometimes there is problems with the connected usb hub (I add a remote with usb)
- Sometimes audio does not route to external display, unplug plug needed

**Acknowledgements:**
- Thanks to @Lanchon for the original work on the phone
- Thanks to @ExyHyperBrick and all the contributers for the unofficial LOS 24 build
- Thanks to all people providing Lineage OS, AOSP, Linux and so on
