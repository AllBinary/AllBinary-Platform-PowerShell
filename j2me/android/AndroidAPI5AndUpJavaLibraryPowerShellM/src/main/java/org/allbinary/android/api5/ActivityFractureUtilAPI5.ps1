# Generated Code Do Not Modify
# package org.allbinary.android.api5

class ActivityFractureUtilAPI5 : ActivityFractureUtilAPI1 {
    [object] $FEATURE_TOUCHSCREEN_MULTITOUCH = $null
    [object] $FEATURE_TOUCHSCREEN = $null
    [object] $FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = $null
    static [object] $instance5 = $null

    static ActivityFractureUtilAPI5() {
        [ActivityFractureUtilAPI5]::instance5 = [ActivityFractureUtilAPI5]::new().jinit_ActivityFractureUtilAPI5_0()
    }

    [void] initFields_ActivityFractureUtilAPI5() {
        $this.FEATURE_TOUCHSCREEN_MULTITOUCH = 'android.hardware.touchscreen.multitouch'
        $this.FEATURE_TOUCHSCREEN = 'android.hardware.touchscreen'
        $this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = 'android.hardware.touchscreen.multitouch.distinct'
    }

    [object] jinit_ActivityFractureUtilAPI5_0() {
        $this.jinit_ActivityFractureUtilAPI1_0()
        $this.initFields_ActivityFractureUtilAPI5()
        return $this
    }
    static [object] getInstance_0() {
        return [ActivityFractureUtilAPI5]::instance5
        return $null
    }
    [void] process_1($activity) {
        $touchScreenFactory = [TouchScreenFactory]::getInstance_0()
        $touchScreenTypeFactory = [TouchScreenTypeFactory]::getInstance_0()
        $touchScreenFactory.setTouch_1($this.isTouch_1($activity))
        $touchScreenFactory.setMultiTouch_1($this.isMultiTouch_1($activity))
        $touchScreenFactory.setMultiTouchDistinct_1($this.isMultiTouchDistinct_1($activity))
        $touchScreenTypeFactory.update_1($activity)
        $commonStrings = [CommonStrings]::getInstance_0()
        [PreLogUtil]::put_3($touchScreenFactory.toString_0(), $this, $commonStrings.PROCESS)
    }
    [object] isTouch_1($activity) {
        return $this.isFeature_2($activity, $this.FEATURE_TOUCHSCREEN)
        return $null
    }
    [object] isMultiTouch_1($activity) {
        return $this.isFeature_2($activity, $this.FEATURE_TOUCHSCREEN_MULTITOUCH)
        return $null
    }
    [object] isMultiTouchDistinct_1($activity) {
        return $this.isFeature_2($activity, $this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT)
        return $null
    }
    [object] isFeature_2($activity, $property) {
        return $activity.getPackageManager_0().hasSystemFeature_1($property)
        return $null
    }
}


