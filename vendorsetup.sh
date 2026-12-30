(
    apply_local_patch() {
        local repo="$1"
        local patch="$2"
        [ -e "$repo/.git" ] || return 0
        [ -f "$patch" ] || { echo "[vendorsetup] WARN: missing $patch"; return 0; }

        if git -C "$repo" apply --reverse --check "$patch" >/dev/null 2>&1; then
            : # Patch is already applied
        elif git -C "$repo" apply --check "$patch" >/dev/null 2>&1; then
            git -C "$repo" apply "$patch"
            echo "[vendorsetup] Applied $(basename "$patch") to $repo"
        else
            echo "[vendorsetup] WARN: $(basename "$patch") did not apply cleanly to $repo"
        fi
    }

    top="${ANDROID_BUILD_TOP:-$(pwd)}"
    patch_dir="$top/device/samsung/j5x-common/patches"
    apply_local_patch "$top/frameworks/av" "$patch_dir/MediaCodecSource.cpp.patch"
    apply_local_patch "$top/frameworks/base" "$patch_dir/StatusBar.java.patch"
    apply_local_patch "$top/hardware/interfaces" "$patch_dir/android.hardware.gnss@1.0-service.rc.patch"
    apply_local_patch "$top/packages/apps/Gallery2" "$patch_dir/LocalVideo.java.patch"
    apply_local_patch "$top/packages/modules/NetworkStack" "$patch_dir/TcpSocketTracker.java.patch"
    apply_local_patch "$top/system/apex" "$patch_dir/apexer.py.patch"
    apply_local_patch "$top/vendor/qcom/opensource/power" "$patch_dir/android.hardware.power-service-qti.rc.patch"
    apply_local_patch "$top/vendor/qcom/opensource/power" "$patch_dir/power-8916.c.patch"
    apply_local_patch "$top/hardware/lineage/interfaces/cryptfshw" "$patch_dir/cryptfshw-Types.h.patch"
    apply_local_patch "$top/vendor/qcom/opensource/cryptfs_hw" "$patch_dir/cryptfs_hw.cpp.patch"

)
