# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class NoMenuInputProcessor : BasicMenuInputProcessor {
    static [object] $SINGLETON = $null

    static NoMenuInputProcessor() {
        [NoMenuInputProcessor]::SINGLETON = [NoMenuInputProcessor]::new().jinit_NoMenuInputProcessor_0()
    }

    [void] initFields_NoMenuInputProcessor() {
    }
    static [object] getInstance_0() {
        return [NoMenuInputProcessor]::SINGLETON
        return $null
    }
    [object] jinit_NoMenuInputProcessor_0() {
        $this.jinit_BasicMenuInputProcessor_3([BasicArrayListUtil]::getInstance_0().getImmutableInstance_0(), [JR]::i32(-1), [NullCanvas]::NULL_CANVAS)
        $this.initFields_NoMenuInputProcessor()
        return $this
    }
    [void] onDownGameKeyEvent_1($gameKeyEvent) {
    }
    [void] onUpGameKeyEvent_1($gameKeyEvent) {
    }
    [void] onMotionGestureEvent_1($motionGestureEvent) {
    }
}


