# Generated Code Do Not Modify
# package org.allbinary.game.layer

class LinePathRelativeAnimation : LinePathAnimation {
    static [object] $instanceC = $null

    static LinePathRelativeAnimation() {
        [LinePathRelativeAnimation]::instanceC = [LinePathRelativeAnimation]::new().jinit_LinePathRelativeAnimation_0()
    }

    [void] initFields_LinePathRelativeAnimation() {
    }

    [object] jinit_LinePathRelativeAnimation_0() {
        $this.jinit_LinePathAnimation_0()
        $this.initFields_LinePathRelativeAnimation()
        return $this
    }
    static [object] getInstance_0() {
        return [LinePathRelativeAnimation]::instanceC
        return $null
    }
    [void] paint_4($graphics, $point, $nextPoint, $tiledLayer) {
        $graphics.drawLine_4([JR]::i32($nextPoint.getX_0() - $tiledLayer.getXP_0()), [JR]::i32($nextPoint.getY_0() - $tiledLayer.getYP_0()), [JR]::i32($point.getX_0() - $tiledLayer.getXP_0()), [JR]::i32($point.getY_0() - $tiledLayer.getYP_0()))
    }
}


