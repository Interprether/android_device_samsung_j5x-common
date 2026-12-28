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
    apply_local_patch "$top/packages/apps/Gallery2" "$patch_dir/LocalVideo.java.patch"
)
