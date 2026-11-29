# Generated Code Do Not Modify
# package org.allbinary.game.input

class J2MEGameInputMapping : PersistentInputMapping {

    [void] initFields_J2MEGameInputMapping() {
    }
    [object] jinit_J2MEGameInputMapping_0() {
        $this.jinit_PersistentInputMapping_1([GamePersistanceStrings]::getInstance_0().SAVED_INPUT_CONFIGURATION_RECORD_ID)
        $this.initFields_J2MEGameInputMapping()
        return $this
    }
    [void] init_1($abeClientInformation) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.INIT)
        [J2MEKeyFactory]::getInstance_0().init_0()
        ([PersistentInputMapping]$this).init_1($abeClientInformation)
        if ((($this.getTotalMapped_0() -eq 0) -or $this.isDefaultNew_0())) {
            $this.getInputMapping_0().addMapping_1($this.getDefault_0())
            $this.save_1($abeClientInformation)
        }
    }
    [object] isDelete_1($input_) {
        if (([JR]::eq($input_, [GameKeyFactory]::getInstance_0().GAME_D))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isSystemInput_1($input_) {
        return $false
        return $null
    }
}


