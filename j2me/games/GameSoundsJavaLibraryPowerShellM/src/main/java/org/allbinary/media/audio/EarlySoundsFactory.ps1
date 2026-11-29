# Generated Code Do Not Modify
# package org.allbinary.media.audio

class EarlySoundsFactory : BaseSoundsFactory {
    static [object] $instance = $null

    static EarlySoundsFactory() {
        [EarlySoundsFactory]::instance = [EarlySoundsFactory]::new().jinit_EarlySoundsFactory_0()
    }

    [void] initFields_EarlySoundsFactory() {
    }

    [object] jinit_EarlySoundsFactory_0() {
        $this.jinit_BaseSoundsFactory_0()
        $this.initFields_EarlySoundsFactory()
        return $this
    }
    [object] getSoundInterfaceArray_0() {
        $soundInterfaceArray = [object[]]::new(2)
        $index = 0
        $soundInterfaceArray[($index++)] = [SelectSound]::getInstance_0()
        $soundInterfaceArray[($index++)] = [ErrorSound]::getInstance_0()
        return $soundInterfaceArray
        return $null
    }
    static [object] getInstance_0() {
        return [EarlySoundsFactory]::instance
        return $null
    }
}


