# Generated Code Do Not Modify
# package org.allbinary.media

class AllBinaryVibration : AllBinaryVibrationME {
    static [object] $VIBRATION = $null

    static AllBinaryVibration() {
        [AllBinaryVibration]::VIBRATION = [AllBinaryNoVibration]::NO_VIBRATION
    }

    [void] initFields_AllBinaryVibration() {
    }
    [object] jinit_AllBinaryVibration_0() {
        $this.jinit_AllBinaryVibrationME_0()
        $this.initFields_AllBinaryVibration()
        return $this
    }
    static [object] getInstance_0() {
        return [AllBinaryVibration]::VIBRATION
        return $null
    }
    static [void] init_0() {
        if (([JR]::eq([GameConfigurationCentral]::getInstance_0().VIBRATION.getValue_0().intValue_0(), 0))) {
            [AllBinaryVibration]::VIBRATION = [AllBinaryNoVibration]::NO_VIBRATION
        } else {
            [AllBinaryVibration]::VIBRATION = [AllBinaryVibration]::new().jinit_AllBinaryVibration_0()
        }
    }
    [void] vibrate_3($duration, $type, $volume) {
    }
}


