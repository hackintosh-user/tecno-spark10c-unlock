#!/system/bin/sh
MODDIR=${0%/*}
chcon u:object_r:vendor_configs_file:s0 $MODDIR/system/vendor/etc/seccomp_policy/*
