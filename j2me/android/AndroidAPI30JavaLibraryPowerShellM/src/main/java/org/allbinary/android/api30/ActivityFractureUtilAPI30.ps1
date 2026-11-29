# Generated Code Do Not Modify
# package org.allbinary.android.api30

class ActivityFractureUtilAPI30 : ActivityFractureUtilAPI5 {
    static [object] $instance30 = $null

    static ActivityFractureUtilAPI30() {
        [ActivityFractureUtilAPI30]::instance30 = [ActivityFractureUtilAPI30]::new().jinit_ActivityFractureUtilAPI30_0()
    }

    [void] initFields_ActivityFractureUtilAPI30() {
    }

    [object] jinit_ActivityFractureUtilAPI30_0() {
        $this.jinit_ActivityFractureUtilAPI5_0()
        $this.initFields_ActivityFractureUtilAPI30()
        return $this
    }
    static [object] getInstance_0() {
        return [ActivityFractureUtilAPI30]::instance30
        return $null
    }
    [void] setFullScreen_1($activity) {
        $window = $activity.getWindow_0()
        $windowInsetsController = [WindowCompat]::getInsetsController_2($window, $window.getDecorView_0())
        $windowInsetsController.hide_1([WindowInsetsCompat]::Type.systemBars_0())
        $windowInsetsController.setSystemBarsBehavior_1([WindowInsetsControllerCompat]::BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)
    }
}


