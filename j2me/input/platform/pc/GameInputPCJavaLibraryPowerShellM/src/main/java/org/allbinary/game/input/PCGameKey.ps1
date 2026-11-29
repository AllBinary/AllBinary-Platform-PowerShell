# Generated Code Do Not Modify
# package org.allbinary.game.input

class PCGameKey : Input {

    [void] initFields_PCGameKey() {
    }
    [object] jinit_PCGameKey_2($keyCode, $name_l) {
        $this.jinit_Input_2($keyCode, $name_l)
        $this.initFields_PCGameKey()
        $id_l = $this.getId_0()
        if (($id_l -ge 0)) {
            [InputFactory]::getInstance_0().add_2($id_l, $this)
        }
        return $this
    }
    [object] toString_0() {
        return ('PCGameKey: ' + ([Input]$this).toString_0())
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


