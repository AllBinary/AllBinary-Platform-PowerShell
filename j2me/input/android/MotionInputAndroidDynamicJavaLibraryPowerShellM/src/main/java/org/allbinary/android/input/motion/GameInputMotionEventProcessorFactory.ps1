# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class GameInputMotionEventProcessorFactory : JObject {

    [void] initFields_GameInputMotionEventProcessorFactory() {
    }

    [object] jinit_GameInputMotionEventProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInputMotionEventProcessorFactory()
        return $this
    }
    static [object] getInstance_0() {
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        if (($SDK_VERSION -le 4)) {
            return [GameInputMotionEventProcessorAPI1]::getInstance_0()
        } else {
            return [GameInputMotionEventProcessorAPI5]::getInstance_0()
        }
        return $null
    }
}


