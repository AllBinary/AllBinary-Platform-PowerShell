# Generated Code Do Not Modify
# package org.allbinary.media.audio

class UpgradeSound : CompositeSound {
    static [object] $soundInterface = $null

    static UpgradeSound() {
        [UpgradeSound]::soundInterface = [UpgradeSound]::new().jinit_UpgradeSound_0()
    }

    [void] initFields_UpgradeSound() {
    }
    [object] jinit_UpgradeSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/upgrade.wav')
        $this.initFields_UpgradeSound()
        return $this
    }
    static [object] getInstance_0() {
        return [UpgradeSound]::soundInterface
        return $null
    }
}


