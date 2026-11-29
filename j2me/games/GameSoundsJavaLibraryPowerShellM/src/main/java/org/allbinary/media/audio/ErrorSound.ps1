# Generated Code Do Not Modify
# package org.allbinary.media.audio

class ErrorSound : CompositeSound {
    static [object] $soundInterface = $null

    static ErrorSound() {
        [ErrorSound]::soundInterface = [ErrorSound]::new().jinit_ErrorSound_0()
    }

    [void] initFields_ErrorSound() {
    }
    [object] jinit_ErrorSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/error.wav')
        $this.initFields_ErrorSound()
        return $this
    }
    static [object] getInstance_0() {
        return [ErrorSound]::soundInterface
        return $null
    }
}


