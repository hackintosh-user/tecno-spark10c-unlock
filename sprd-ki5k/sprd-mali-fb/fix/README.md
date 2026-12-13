# Facebook Reels fix (Mali)

Reels crash Facebook's render thread on the Mali GL path. This script switches HWUI to `skiavk` for a few seconds when Facebook starts, then back to `skiagl`. A global Vulkan switch crashes WebView apps.

- Off switch: `touch /data/adb/mali_fb_fix/off`
- Log: `/data/adb/mali_fb_fix/log`
- Facebook's built-in browser may still crash
