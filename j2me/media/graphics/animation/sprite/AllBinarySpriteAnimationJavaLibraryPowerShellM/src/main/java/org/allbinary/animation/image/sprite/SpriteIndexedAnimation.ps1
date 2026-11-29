# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class SpriteIndexedAnimation : IndexedAnimation {
    static [string] $jinterfaces = ' ColorCompositeInterface '
    [object] $sprite = $null
    [object] $image = $null
    [object] $basicColorArray = $null

    [void] initFields_SpriteIndexedAnimation() {
    }
    [object] jinit_SpriteIndexedAnimation_4($sprite_l, $image_l, $basicColorArray_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_SpriteIndexedAnimation()
        $this.sprite = $sprite_l
        $this.image = $image_l
        $this.basicColorArray = $basicColorArray_l
        if ((($this.basicColorArray.Length -ne 0) -and ($this.getSize_0() -ne $this.basicColorArray.Length))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().TOTAL_LABEL).appendint_1($this.getSize_0()).append_1('!=').appendint_1($this.basicColorArray.Length).toString_0()))
        }
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        $index = 0
        for (; ($index -lt $this.basicColorArray.Length); $index++) {
            if (([JR]::eq($basicColor_l, $this.basicColorArray[$index]))) {
                $this.setFrame_1($index)
                break
            }
        }
    }
    [object] getBasicColorP_0() {
        if (($this.basicColorArray.Length -lt $this.getFrame_0())) {
            return $this.basicColorArray[$this.getFrame_0()]
        } else {
            return [BasicColorFactory]::getInstance_0().WHITE
        }
        return $null
    }
    [void] paintFrame_4($graphics, $frame, $x, $y) {
        $this.setFrame_1($frame)
        $this.sprite.setPosition_2($x, $y)
        $this.sprite.paint_1($graphics)
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.sprite.setPosition_2($x, $y)
        $this.sprite.paint_1($graphics)
    }
    [void] paint_1($graphics) {
        $this.sprite.paint_1($graphics)
    }
    [void] nextFrame_0() {
        $this.sprite.nextFrame_0()
    }
    [void] previousFrame_0() {
        $this.sprite.prevFrame_0()
    }
    [object] getSize_0() {
        return $this.sprite.getRawFrameCount_0()
        return $null
    }
    [void] setFrame_1($frame) {
        $this.sprite.setFrame_1($frame)
    }
    [object] getFrame_0() {
        return $this.sprite.getFrame_0()
        return $null
    }
    [object] isLastFrame_0() {
        if (([JR]::eq($this.sprite.getFrame_0(), [JR]::i32($this.getSize_0() - 1)))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getLastFrame_0() {
        return $this.getSize_0()
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] close_0() {
    }
    [void] finalize_0() {
    }
}


