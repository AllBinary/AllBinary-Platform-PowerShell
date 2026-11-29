# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class HackRotationSpriteIndexedAnimation : RotationAnimation {
    [object] $sprite = $null
    [object] $image = $null

    [void] initFields_HackRotationSpriteIndexedAnimation() {
    }
    [object] jinit_HackRotationSpriteIndexedAnimation_4($sprite_l, $image_l, $angleInfo_l, $animationBehavior) {
        $this.jinit_RotationAnimation_3($angleInfo_l, [CircularIndexUtil]::createInstance_1([JR]::idiv(360, $angleInfo_l.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior)
        $this.initFields_HackRotationSpriteIndexedAnimation()
        $this.sprite = $sprite_l
        $this.image = $image_l
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
    }
    [void] paintFrame_4($g, $frame, $x, $y) {
        $this.setFrame_1($frame)
        $this.paintXY_3($g, $x, $y)
    }
    [void] paintXY_3($g, $x, $y) {
        $this.sprite.setPosition_2($x, $y)
        $this.paint_1($g)
    }
    [void] paint_1($g) {
        $this.sprite.paint_1($g)
    }
    [void] nextRotation_0() {
        $this.sprite.nextFrame_0()
    }
    [void] previousRotation_0() {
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
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
}


