# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class NoMotionEventProcessor : MotionEventProcessor {
    static [object] $SINGLETON = $null

    static NoMotionEventProcessor() {
        [NoMotionEventProcessor]::SINGLETON = [MotionEventProcessor]::new().jinit_MotionEventProcessor_0()
    }

    [void] initFields_NoMotionEventProcessor() {
    }

    [object] jinit_NoMotionEventProcessor_0() {
        $this.jinit_MotionEventProcessor_0()
        $this.initFields_NoMotionEventProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [NoMotionEventProcessor]::SINGLETON
        return $null
    }
}


