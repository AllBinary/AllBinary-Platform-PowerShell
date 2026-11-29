# Generated Code Do Not Modify
# package org.allbinary.game.input

class J2MEGameKey : Input {

    [void] initFields_J2MEGameKey() {
    }
    [object] jinit_J2MEGameKey_2($key, $keyName) {
        $this.jinit_Input_2($key, $keyName)
        $this.initFields_J2MEGameKey()
        $id_l = $this.getId_0()
        if (($id_l -ge 0)) {
            $inputFactory = [InputFactory]::getInstance_0()
            $inputFactory.add_2($id_l, $this)
        }
        return $this
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1('J2MEGameKey: ').append_1(([Input]$this).toString_0()).toString_0()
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


