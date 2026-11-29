# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

class GeologicalResource : JObject {
    [object] $total = 0
    [object] $initTotal = 0

    [void] initFields_GeologicalResource() {
    }
    [object] jinit_GeologicalResource_1($initTotal_l) {
        $this.jinit_JObject_0()
        $this.initFields_GeologicalResource()
        $this.initTotal = $initTotal_l
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.setTotal_1($this.initTotal)
    }
    [void] add_1($value) {
        $max = [JInteger]::MAX_VALUE
        if (([JR]::i32($this.getTotal_0() + $value) -gt $max)) {
            $this.setTotal_1($max)
        } else {
            $this.setTotal_1([JR]::i32($this.getTotal_0() + $value))
        }
    }
    [void] remove_1($value) {
        if (([JR]::i32($this.getTotal_0() - $value) -lt 0)) {
            $this.setTotal_1(0)
        } else {
            $this.setTotal_1([JR]::i32($this.getTotal_0() - $value))
        }
    }
    [object] getTotal_0() {
        return $this.total
        return $null
    }
    [void] setTotal_1($total_l) {
        $this.total = $total_l
    }
}


