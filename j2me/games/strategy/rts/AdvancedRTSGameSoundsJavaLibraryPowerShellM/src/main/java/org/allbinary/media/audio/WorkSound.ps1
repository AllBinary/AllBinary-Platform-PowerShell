# Generated Code Do Not Modify
# package org.allbinary.media.audio

class WorkSound : CompositeSound {
    static [object] $soundInterface = $null

    static WorkSound() {
        [WorkSound]::soundInterface = [WorkSound]::new().jinit_WorkSound_0()
    }

    [void] initFields_WorkSound() {
    }
    [object] jinit_WorkSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/work.wav')
        $this.initFields_WorkSound()
        return $this
    }
    static [object] getInstance_0() {
        return [WorkSound]::soundInterface
        return $null
    }
}


