# Generated Code Do Not Modify
# package org.allbinary.game.input

class AndroidGameKey : Input {

    [void] initFields_AndroidGameKey() {
    }
    [object] jinit_AndroidGameKey_2($keyCode, $name_l) {
        $this.jinit_Input_2($keyCode, $name_l)
        $this.initFields_AndroidGameKey()
        $inputFactory = [InputFactory]::getInstance_0()
        $inputFactory.inputIntegerArray[$this.getId_0()] = $this
        return $this
    }
    [object] toString_0() {
        return ('AndroidGameKey: ' + ([Input]$this).toString_0())
        return $null
    }
    static [object] getString_1($keyCode) {
        $input_ = [InputFactory]::getInstance_0().getInstanceById_1($keyCode)
        if ((-not [JR]::isNull($input_))) {
            return $input_.getName_0()
        } else {
            return [StringUtil]::getInstance_0().EMPTY_STRING
        }
        return $null
    }
}


