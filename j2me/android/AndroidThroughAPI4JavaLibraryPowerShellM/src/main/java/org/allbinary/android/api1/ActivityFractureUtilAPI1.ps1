# Generated Code Do Not Modify
# package org.allbinary.android.api1

class ActivityFractureUtilAPI1 : ActivityFractureUtil {
    static [object] $instance = $null

    static ActivityFractureUtilAPI1() {
        [ActivityFractureUtilAPI1]::instance = [ActivityFractureUtilAPI1]::new().jinit_ActivityFractureUtilAPI1_0()
    }

    [void] initFields_ActivityFractureUtilAPI1() {
    }

    [object] jinit_ActivityFractureUtilAPI1_0() {
        $this.jinit_ActivityFractureUtil_0()
        $this.initFields_ActivityFractureUtilAPI1()
        return $this
    }
    static [object] getInstance_0() {
        return [ActivityFractureUtilAPI1]::instance
        return $null
    }
    [void] process_1($activity) {
    }
    [void] setFullScreen_1($activity) {
        $activity.getWindow_0().setFlags_2([WindowManager]::LayoutParams.FLAG_FULLSCREEN, [WindowManager]::LayoutParams.FLAG_FULLSCREEN)
    }
}


