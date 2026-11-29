# Generated Code Do Not Modify
# package org.allbinary.layer

class Layer : JObject {
    [object] $logUtil = $null
    [object] $x = 0
    [object] $y = 0
    [object] $z = 0
    [object] $width = 0
    [object] $height = 0
    [object] $visible = $false
    static [object] $ID = $null

    static Layer() {
        [Layer]::ID = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
    }

    [void] initFields_Layer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.z = 3
        $this.visible = $true
    }
    [object] jinit_Layer_2($width_l, $height_l) {
        $this.jinit_JObject_0()
        $this.initFields_Layer()
        $this.setLayerWidth_1($width_l)
        $this.setLayerHeight_1($height_l)
        return $this
    }
    [void] setPosition_3($x_l, $y_l, $z_l) {
        $this.x = $x_l
        $this.y = $y_l
        $this.z = $z_l
    }
    [void] moveDXY_2($dx, $dy) {
        $this.x = [JR]::i32($this.x + $dx)
        $this.y = [JR]::i32($this.y + $dy)
    }
    [void] moveDXYZ_3($dx, $dy, $dz) {
        $this.x = [JR]::i32($this.x + $dx)
        $this.y = [JR]::i32($this.y + $dy)
        $this.z = [JR]::i32($this.z + $dz)
    }
    [object] getXP_0() {
        return $this.x
        return $null
    }
    [object] getYP_0() {
        return $this.y
        return $null
    }
    [object] getZP_0() {
        return $this.z
        return $null
    }
    [object] getWidth_0() {
        return $this.width
        return $null
    }
    [object] getHeight_0() {
        return $this.height
        return $null
    }
    [object] getDepth_0() {
        return 0L
        return $null
    }
    [void] setVisible_1($visible_l) {
        $this.visible = $visible_l
    }
    [object] isVisible_0() {
        return $this.visible
        return $null
    }
    [void] paint_1($graphics) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $canvasStrings = [CanvasStrings]::getInstance_0()
        $this.logUtil.putF_3($commonStrings.NOT_IMPLEMENTED, $this, $canvasStrings.PAINT)
    }
    [void] setLayerWidth_1($width_l) {
        if (($width_l -lt 0)) {
            throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_0())
        }
        $this.width = $width_l
    }
    [void] setLayerHeight_1($height_l) {
        if (($height_l -lt 0)) {
            throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_0())
        }
        $this.height = $height_l
    }
    [void] toStringAppend_1($stringBuffer) {
    }
}


