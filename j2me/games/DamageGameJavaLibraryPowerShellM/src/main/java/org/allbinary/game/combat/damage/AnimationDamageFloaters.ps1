# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage

class AnimationDamageFloaters : DamageFloaters {
    [object] $logUtil = $null
    [object] $layerInterface = $null
    [object] $animationInterfaceArray = $null
    [object] $circularIndexUtil = $null
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AnimationDamageFloaters() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AnimationDamageFloaters_4($layerInterface_l, $animationInterfaceArray_l, $dx_l, $dy_l) {
        $this.jinit_DamageFloaters_0()
        $this.initFields_AnimationDamageFloaters()
        $this.animationInterfaceArray = $animationInterfaceArray_l
        $index = [JR]::i32($this.animationInterfaceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.animationInterfaceArray[$index].setFrame_1([JR]::i32($this.animationInterfaceArray[$index].getSize_0() - 1))
        }
        $this.layerInterface = $layerInterface_l
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.animationInterfaceArray.Length)
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [void] add_1($damage) {
        $i = $this.circularIndexUtil.getIndex_0()
        $this.animationInterfaceArray[$i].setFrame_1(0)
        $this.circularIndexUtil.next_0()
    }
    [void] paint_1($graphics) {
        try {
            $viewPosition = $this.layerInterface.getViewPosition_0()
            $x = $viewPosition.getX_0()
            $y = $viewPosition.getY_0()
            $index = 0
            for (; ($index -lt $this.animationInterfaceArray.Length); $index++) {
                $animationInterface = $this.animationInterfaceArray[$index]
                if (($animationInterface.getFrame_0() -lt [JR]::i32($animationInterface.getAnimationSize_0() - 1))) {
                    $delta = [JR]::imul($animationInterface.getFrame_0(), 20)
                    $animationInterface.paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32([JR]::i32($y - $delta) + $this.dy))
                    $animationInterface.nextFrame_0()
                }
            }
        } catch {
            $jcaughtN69518 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69518, [Exception])) {
                $e = $jcaughtN69518
            $commonStrings = [CommonStrings]::getInstance_0()
            $canvasStrings = [CanvasStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $canvasStrings.PAINT, $e)
            } else {
                throw $jcaughtN69518
            }
        }
    }
}


