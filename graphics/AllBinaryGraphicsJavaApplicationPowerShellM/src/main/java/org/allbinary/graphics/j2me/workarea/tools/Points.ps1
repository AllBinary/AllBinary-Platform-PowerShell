# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class Points : JObject {
    static [string] $jinterfaces = ' PointsInterface '
    [object] $pointVector = $null

    [void] initFields_Points() {
    }
    [object] jinit_Points_0() {
        $this.jinit_JObject_0()
        $this.initFields_Points()
        $this.pointVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] init_0() {
        $this.pointVector.clear_0()
    }
    [object] getPoints_0() {
        return $this.pointVector
        return $null
    }
    [void] addPoints_1($vector) {
        $this.pointVector.addAll2_1($vector)
    }
    [object] isValid_0() {
        if (($this.pointVector.size_0() -gt 1)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getSize_0() {
        return $this.pointVector.size_0()
        return $null
    }
}


