# Generated Code Do Not Modify
# package org.allbinary.media.audio

class DowngradeSound : CompositeSound {
    static [object] $soundInterface = $null

    static DowngradeSound() {
        [DowngradeSound]::soundInterface = [DowngradeSound]::new().jinit_DowngradeSound_0()
    }

    [void] initFields_DowngradeSound() {
    }
    [object] jinit_DowngradeSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/downgrade.wav')
        $this.initFields_DowngradeSound()
        return $this
    }
    static [object] getInstance_0() {
        return [DowngradeSound]::soundInterface
        return $null
    }
}


