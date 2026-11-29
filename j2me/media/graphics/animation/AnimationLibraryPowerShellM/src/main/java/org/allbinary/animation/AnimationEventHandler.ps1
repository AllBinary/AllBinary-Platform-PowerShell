# Generated Code Do Not Modify
# package org.allbinary.animation

class AnimationEventHandler : BasicEventHandler {
    static [object] $eventHandler = $null

    static AnimationEventHandler() {
        [AnimationEventHandler]::eventHandler = [AnimationEventHandler]::new().jinit_AnimationEventHandler_0()
    }

    [void] initFields_AnimationEventHandler() {
    }
    [object] jinit_AnimationEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_AnimationEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [AnimationEventHandler]::eventHandler
        return $null
    }
}


