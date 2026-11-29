# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class MultiKeyPressesAI : KeyPressesAI {
    [object] $toggleTimeHelper = $null
    [object] $gameTickTimeDelayHelper = $null

    [void] initFields_MultiKeyPressesAI() {
        $this.toggleTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(600)
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
    }
    [object] jinit_MultiKeyPressesAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_KeyPressesAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_MultiKeyPressesAI()
        $this.update_0()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
    }
    [void] update_0() {
        $gameInput_l = $this.getGameInput_0()
        $keys_l = $this.keys
        $size = $keys_l.Length
        if ($this.isOn_0()) {
            $index = 0
            for (; ($index -lt $size); $index++) {
                $key = $keys_l[$index].intValue_0()
                if (($key -ne [JR]::i32(-1))) {
                    $gameInput_l.add_1($this.gameKeyEventFactory.getInstanceForKey_2($this, $key))
                }
            }
        } else {
            $index = 0
            for (; ($index -lt $size); $index++) {
                $key = $keys_l[$index].intValue_0()
                if (($key -ne [JR]::i32(-1))) {
                    $gameInput_l.addForRemoval_1($this.gameKeyEventFactory.getInstanceForKey_2($this, $key))
                }
            }
        }
    }
    [void] toggle_0() {
        if ($this.toggleTimeHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
            ([KeyPressesAI]$this).toggle_0()
            $this.update_0()
        }
    }
    [void] disable_0() {
        if ($this.toggleTimeHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
            ([KeyPressesAI]$this).disable_0()
            $this.update_0()
        }
    }
    [void] enable_0() {
        if ($this.toggleTimeHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
            ([KeyPressesAI]$this).enable_0()
            $this.update_0()
        }
    }
}


