# Generated Code Do Not Modify
# package org.allbinary.android.api19

class ActivityFractureUtilAPI19 : ActivityFractureUtilAPI5 {
    static [object] $instance19 = $null

    static ActivityFractureUtilAPI19() {
        [ActivityFractureUtilAPI19]::instance19 = [ActivityFractureUtilAPI19]::new().jinit_ActivityFractureUtilAPI19_0()
    }

    [void] initFields_ActivityFractureUtilAPI19() {
    }

    [object] jinit_ActivityFractureUtilAPI19_0() {
        $this.jinit_ActivityFractureUtilAPI5_0()
        $this.initFields_ActivityFractureUtilAPI19()
        return $this
    }
    static [object] getInstance_0() {
        return [ActivityFractureUtilAPI19]::instance19
        return $null
    }
    [void] setFullScreen_1($activity) {
        $decorView = $activity.getWindow_0().getDecorView_0()
        $visibility = (([View]::SYSTEM_UI_FLAG_IMMERSIVE_STICKY -bor [View]::SYSTEM_UI_FLAG_HIDE_NAVIGATION) -bor [View]::SYSTEM_UI_FLAG_FULLSCREEN)
        $decorView.setSystemUiVisibility_1($visibility)
    }
}


