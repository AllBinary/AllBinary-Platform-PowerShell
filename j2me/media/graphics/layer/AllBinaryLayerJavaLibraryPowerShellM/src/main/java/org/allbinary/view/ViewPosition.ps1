# Generated Code Do Not Modify
# package org.allbinary.view

class ViewPosition : ViewPositionBase {
    [object] $allbinaryLayer = $null

    [void] initFields_ViewPosition() {
        $this.allbinaryLayer = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
    }
    static [object] getInstanceD_0() {
        return [ViewPosition]::new().jinit_ViewPosition_3(0, 0, 0)
        return $null
    }
    [object] jinit_ViewPosition_3($x_l, $y_l, $z_l) {
        $this.jinit_ViewPositionBase_3($x_l, $y_l, $z_l)
        $this.initFields_ViewPosition()
        return $this
    }
    [object] getX_0() {
        return $this.allbinaryLayer.getXP_0()
        return $null
    }
    [object] getY_0() {
        return $this.allbinaryLayer.getYP_0()
        return $null
    }
    [object] getZ_0() {
        return $this.allbinaryLayer.getZP_0()
        return $null
    }
    [object] getX2_0() {
        return [JR]::i32($this.getX_0() + $this.allbinaryLayer.getWidth_0())
        return $null
    }
    [object] getY2_0() {
        return [JR]::i32($this.getY_0() + $this.allbinaryLayer.getHeight_0())
        return $null
    }
    [object] getZ2_0() {
        return [JR]::i32(([JR]::i64([long]($this.getZ_0()) + $this.allbinaryLayer.getDepth_0())))
        return $null
    }
    [void] setAllbinaryLayer_1($allbinaryLayer_l) {
        $this.allbinaryLayer = $allbinaryLayer_l
    }
}


