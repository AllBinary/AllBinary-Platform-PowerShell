# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class LineAnimation : Animation {
    static [string] $jinterfaces = ' ColorCompositeInterface PositionInterface '
    [object] $newLine = $null
    [object] $tempLine = $null
    [object] $line = $null

    [void] initFields_LineAnimation() {
        $this.newLine = [JR]::newArray2('int', 2, 2)
        $this.tempLine = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY
        $this.line = [JR]::newArray2('int', 2, 2)
    }
    [object] jinit_LineAnimation_1($basicColor_l) {
        $this.jinit_Animation_0()
        $this.initFields_LineAnimation()
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] init_2($x, $y) {
        $this.newLine[0][0] = $x
        $this.newLine[0][1] = $y
        $this.newLine[1][0] = $x
        $this.newLine[1][1] = $y
        $this.tempLine = $this.line
        $this.line = $this.newLine
        $this.newLine = $this.tempLine
    }
    [void] setPosition_3($x, $y, $z) {
        $this.newLine[0][0] = $this.line[1][0]
        $this.newLine[0][1] = $this.line[1][1]
        $this.newLine[1][0] = $x
        $this.newLine[1][1] = $y
        $this.tempLine = $this.line
        $this.line = $this.newLine
        $this.newLine = $this.tempLine
    }
    [void] paintXY_3($graphics, $x, $y) {
        $currentLine = $this.line
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        $graphics.drawLine_4($currentLine[0][0], $currentLine[0][1], $currentLine[1][0], $currentLine[1][1])
    }
    [void] nextFrame_0() {
    }
    [object] getBasicColorP_0() {
        return ([Animation]$this).getBasicColorP_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([Animation]$this).setBasicColorP_1($basicColor_l)
    }
}


