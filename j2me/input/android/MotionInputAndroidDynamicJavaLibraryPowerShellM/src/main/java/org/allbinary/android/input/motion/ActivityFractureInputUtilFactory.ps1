# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class ActivityFractureInputUtilFactory : JObject {

    [void] initFields_ActivityFractureInputUtilFactory() {
    }

    [object] jinit_ActivityFractureInputUtilFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ActivityFractureInputUtilFactory()
        return $this
    }
    static [object] getInstance_0() {
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        if (($SDK_VERSION -le 4)) {
            return [ActivityFractureUtilAPI1]::getInstance_0()
        } elseif (($SDK_VERSION -le 15)) {
            return [ActivityFractureUtilAPI5]::getInstance_0()
        } elseif (($SDK_VERSION -le 16)) {
            return [ActivityFractureUtilAPI16]::getInstance_0()
        } else {
            return [ActivityFractureUtilAPI19]::getInstance_0()
        }
        return $null
    }
}


