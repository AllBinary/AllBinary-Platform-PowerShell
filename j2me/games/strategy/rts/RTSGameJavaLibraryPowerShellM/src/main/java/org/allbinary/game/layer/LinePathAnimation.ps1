# Generated Code Do Not Modify
# package org.allbinary.game.layer

class LinePathAnimation : JObject {
    static [object] $instance = $null

    static LinePathAnimation() {
        [LinePathAnimation]::instance = [LinePathAnimation]::new().jinit_LinePathAnimation_0()
    }

    [void] initFields_LinePathAnimation() {
    }

    [object] jinit_LinePathAnimation_0() {
        $this.jinit_JObject_0()
        $this.initFields_LinePathAnimation()
        return $this
    }
    static [object] getInstance_0() {
        return [LinePathAnimation]::instance
        return $null
    }
    [void] paint_4($graphics, $point, $nextPoint, $tiledLayer) {
        $graphics.drawLine_4($nextPoint.getX_0(), $nextPoint.getY_0(), $point.getX_0(), $point.getY_0())
    }
}


