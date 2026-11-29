# Generated Code Do Not Modify
# package org.allbinary.game.input

class ActivityFractureControllerUtilFactory : JObject {

    [void] initFields_ActivityFractureControllerUtilFactory() {
    }

    [object] jinit_ActivityFractureControllerUtilFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ActivityFractureControllerUtilFactory()
        return $this
    }
    static [object] getInstance_0() {
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        if (($SDK_VERSION -le 8)) {
            return [AndroidAPI1KeyFactory]::getInstance_0()
        } elseif (($SDK_VERSION -le 11)) {
            return [AndroidAPI9KeyFactory]::getInstance_0()
        } else {
            return [AndroidAPI12KeyFactory]::getAPI12Instance_0()
        }
        return $null
    }
}


