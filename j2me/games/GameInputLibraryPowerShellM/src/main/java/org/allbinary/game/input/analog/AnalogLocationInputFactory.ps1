# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

class AnalogLocationInputFactory : JObject {
    [object] $list = $null
    static [object] $instance = $null

    static AnalogLocationInputFactory() {
        [AnalogLocationInputFactory]::instance = [AnalogLocationInputFactory]::new().jinit_AnalogLocationInputFactory_0()
    }

    [void] initFields_AnalogLocationInputFactory() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [AnalogLocationInputFactory]::instance
        return $null
    }
    [object] jinit_AnalogLocationInputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnalogLocationInputFactory()
        return $this
    }
    [void] addPlayer_1($playerInputId) {
        $analogLocationInput = [AnalogLocationInput]::NULL_ANALOG_LOCATION_INPUT
        if (($playerInputId -lt $this.list.size_0())) {
            $analogLocationInput = $this.list.get_1($playerInputId)
        }
        if (([JR]::eq($analogLocationInput, [AnalogLocationInput]::NULL_ANALOG_LOCATION_INPUT))) {
            $analogLocationInput = [AnalogLocationInput]::new().jinit_AnalogLocationInput_1($playerInputId)
            $this.list.add_1($analogLocationInput)
        }
    }
    [object] getInstanceForPlayer_1($playerInputId) {
        return $this.list.get_1($playerInputId)
        return $null
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
}


