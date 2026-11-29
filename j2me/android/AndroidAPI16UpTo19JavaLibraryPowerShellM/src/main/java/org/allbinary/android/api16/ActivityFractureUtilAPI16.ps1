# Generated Code Do Not Modify
# package org.allbinary.android.api16

class ActivityFractureUtilAPI16 : ActivityFractureUtilAPI5 {
    static [object] $instance16 = $null

    static ActivityFractureUtilAPI16() {
        [ActivityFractureUtilAPI16]::instance16 = [ActivityFractureUtilAPI16]::new().jinit_ActivityFractureUtilAPI16_0()
    }

    [void] initFields_ActivityFractureUtilAPI16() {
    }

    [object] jinit_ActivityFractureUtilAPI16_0() {
        $this.jinit_ActivityFractureUtilAPI5_0()
        $this.initFields_ActivityFractureUtilAPI16()
        return $this
    }
    static [object] getInstance_0() {
        return [ActivityFractureUtilAPI16]::instance16
        return $null
    }
    [void] setFullScreen_1($activity) {
        $decorView = $activity.getWindow_0().getDecorView_0()
        $visibility = ([View]::SYSTEM_UI_FLAG_HIDE_NAVIGATION -bor [View]::SYSTEM_UI_FLAG_FULLSCREEN)
        $decorView.setSystemUiVisibility_1($visibility)
    }
}


