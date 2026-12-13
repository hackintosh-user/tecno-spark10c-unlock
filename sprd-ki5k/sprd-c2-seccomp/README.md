# Codec2 seccomp fix

The Unisoc codec service is killed with SIGSYS (`blocked syscall: mremap`) on GSIs, which breaks video in apps such as YouTube and X and camera recording. These policy files allow `mremap`. `post-fs-data.sh` restores their SELinux label on every boot.
