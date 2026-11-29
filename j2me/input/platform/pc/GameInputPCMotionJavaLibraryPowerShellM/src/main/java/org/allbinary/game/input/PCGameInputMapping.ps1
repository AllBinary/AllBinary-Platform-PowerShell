# Generated Code Do Not Modify
# package org.allbinary.game.input

class PCGameInputMapping : PersistentInputMapping {

    [void] initFields_PCGameInputMapping() {
    }
    [object] jinit_PCGameInputMapping_0() {
        $this.jinit_PersistentInputMapping_1([GamePersistanceStrings]::getInstance_0().SAVED_INPUT_CONFIGURATION_RECORD_ID)
        $this.initFields_PCGameInputMapping()
        return $this
    }
    [void] init_1($abeClientInformation) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.INIT)
        [PCKeyFactory]::getInstance_0()
        [TouchMotionGestureFactory]::getInstance_0()
        [TrackballMotionGestureFactory]::getInstance_0()
        [BasicTouchInputFactory]::getInstance_0()
        ([PersistentInputMapping]$this).init_1($abeClientInformation)
        if ((($this.getTotalMapped_0() -eq 0) -or $this.isDefaultNew_0())) {
            $this.getInputMapping_0().addMapping_1($this.getDefault_0())
            $this.save_1($abeClientInformation)
        }
    }
    [object] isDelete_1($input_) {
        if (([JR]::eq($input_, [PCKeyFactory]::getInstance_0().DEL))) {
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


