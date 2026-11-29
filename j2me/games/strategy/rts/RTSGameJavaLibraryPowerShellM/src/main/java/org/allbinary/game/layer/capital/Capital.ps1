# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital

class Capital : JObject {
    [object] $value = 0

    [void] initFields_Capital() {
    }
    [object] jinit_Capital_0() {
        $this.jinit_JObject_0()
        $this.initFields_Capital()
        return $this
    }
    [object] getTotalMoney_0() {
        return $this.value
        return $null
    }
    [void] removeMoney_1($points) {
        $this.value = [JR]::i32($this.value - $points)
    }
    [void] addMoney_1($points) {
        $this.value = [JR]::i32($this.value + $points)
    }
}


