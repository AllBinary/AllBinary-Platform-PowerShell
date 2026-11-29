# Generated Code Do Not Modify
# package org.allbinary.game.input

class Input : JObject {
    [object] $id = 0
    [object] $name = $null

    [void] initFields_Input() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_Input_2($id_l, $name_l) {
        $this.jinit_JObject_0()
        $this.initFields_Input()
        $this.setId_1($id_l)
        $this.setName_1($name_l)
        return $this
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [void] setId_1($key) {
        $this.id = $key
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($keyName) {
        $this.name = $keyName
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Name: ')
        $stringBuffer.append_1($this.getName_0())
        $stringBuffer.append_1(' Id: ')
        $stringBuffer.appendint_1($this.getId_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


