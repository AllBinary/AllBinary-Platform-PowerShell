# Generated Code Do Not Modify
# package org.allbinary.game.input

class InputFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $KEY_CODE_LABEL = $null
    [object] $DEVICE_ID_LABEL = $null
    [object] $MAX = 0
    [object] $inputIntegerArray = $null
    [object] $NO_INPUT = $null
    static [object] $instance = $null

    static InputFactory() {
        [InputFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_InputFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.KEY_CODE_LABEL = 'KeyCode: '
        $this.DEVICE_ID_LABEL = 'DeviceId: '
        $this.MAX = [SmallIntegerSingletonFactory]::getInstance_0().getMin_0()
        $this.inputIntegerArray = [object[]]::new($this.MAX)
        $this.NO_INPUT = [Input]::new().jinit_Input_2(0, $this.commonStrings.UNKNOWN)
    }
    static [object] getInstance_0() {
        if (([JR]::eq([InputFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [InputFactory]::instance = [InputFactory]::new().jinit_InputFactory_0()
        }
        return [InputFactory]::instance
        return $null
    }
    [object] jinit_InputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputFactory()
        $size = $this.inputIntegerArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.inputIntegerArray[$index] = $this.NO_INPUT
        }
        return $this
    }
    [void] add_2($id, $input_) {
        $this.inputIntegerArray[$id] = $input_
    }
    [object] getInstanceById_1($id) {
        if (($id -lt 0)) {
            $id = [JR]::i32(-$id)
        }
        if (($id -gt $this.inputIntegerArray.Length)) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Warning id: ').appendint_1($id).toString_0(), $this, $this.commonStrings.GET_INSTANCE)
            return $this.NO_INPUT
        }
        return $this.inputIntegerArray[$id]
        return $null
    }
}


