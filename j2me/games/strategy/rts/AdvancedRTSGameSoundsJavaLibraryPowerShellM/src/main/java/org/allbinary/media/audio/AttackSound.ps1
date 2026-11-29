# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AttackSound : CompositeSound {
    static [object] $soundInterface = $null

    static AttackSound() {
        [AttackSound]::soundInterface = [AttackSound]::new().jinit_AttackSound_0()
    }

    [void] initFields_AttackSound() {
    }
    [object] jinit_AttackSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/attack.wav')
        $this.initFields_AttackSound()
        return $this
    }
    static [object] getInstance_0() {
        return [AttackSound]::soundInterface
        return $null
    }
}


