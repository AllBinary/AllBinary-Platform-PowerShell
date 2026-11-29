# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class MotionGestureReceiveInterfaceFactory : JObject {

    [void] initFields_MotionGestureReceiveInterfaceFactory() {
    }

    [object] jinit_MotionGestureReceiveInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MotionGestureReceiveInterfaceFactory()
        return $this
    }
    static [object] getInstance_0() {
        $configuration = [MotionGestureConfigurationFactory]::getInstance_0()
        if ((-not $configuration.isExecutingActionsAllowed_0())) {
            return [NullCompleteMotionGestureReceiver]::new().jinit_NullCompleteMotionGestureReceiver_0()
        } else {
            return [ResolveCompleteMotionGestureListener]::new().jinit_ResolveCompleteMotionGestureListener_0()
        }
        return $null
    }
}


