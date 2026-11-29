# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class KeyPressesAI : BasicAI {
    [object] $on = $false
    [object] $keys = $null

    [void] initFields_KeyPressesAI() {
        $this.on = $true
    }
    [object] jinit_KeyPressesAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_KeyPressesAI()
        $this.keys = [object[]]::new($hashtable.size_0())
        $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($hashtable)
        $size = $objectArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.keys[$index] = $hashtable.get_1($objectArray[$index])
        }
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        if ($this.on) {
            $index = 0
            for (; ($index -lt $this.keys.Length); $index++) {
                ([BasicAI]$this).processKeyAI_1($this.keys[$index].intValue_0())
            }
        }
    }
    [void] toggle_0() {
        if ($this.isOn_0()) {
            $this.setOn_1($false)
        } else {
            $this.setOn_1($true)
        }
    }
    [void] disable_0() {
        $this.setOn_1($false)
    }
    [void] enable_0() {
        $this.setOn_1($true)
    }
    [void] setOn_1($on_l) {
        $this.on = $on_l
    }
    [object] isOn_0() {
        return $this.on
        return $null
    }
}


