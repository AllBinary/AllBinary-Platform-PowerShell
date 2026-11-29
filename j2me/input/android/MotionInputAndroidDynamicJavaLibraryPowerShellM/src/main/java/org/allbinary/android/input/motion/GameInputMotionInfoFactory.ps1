# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class GameInputMotionInfoFactory : JObject {

    [void] initFields_GameInputMotionInfoFactory() {
    }

    [object] jinit_GameInputMotionInfoFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInputMotionInfoFactory()
        return $this
    }
    static [object] getInstance_0() {
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        if (($SDK_VERSION -le 4)) {
            return [GameInputMotionInfoAPI1]::getInstance_0()
        } else {
            return [GameInputMotionInfoAPI5]::getInstance_0()
        }
        return $null
    }
}


