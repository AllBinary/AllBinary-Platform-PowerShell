# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class AllBinarySpriteRotationAnimation : HackRotationSpriteIndexedAnimation {

    [void] initFields_AllBinarySpriteRotationAnimation() {
    }
    [object] jinit_AllBinarySpriteRotationAnimation_3($sprite_l, $image_l, $animationBehavior) {
        $this.jinit_HackRotationSpriteIndexedAnimation_4($sprite_l, $image_l, [AngleInfo]::getInstance_1([JR]::i16(([JR]::idiv([AngleFactory]::getInstance_0().TOTAL_ANGLE, $sprite_l.getRawFrameCount_0())))), $animationBehavior)
        $this.initFields_AllBinarySpriteRotationAnimation()
        $this.angleInfo.adjustAngle_1($this.sprite.getFrame_0())
        return $this
    }
    [void] nextRotation_0() {
        $this.sprite.nextFrame_0()
        $this.angleInfo.adjustAngle_1($this.sprite.getFrame_0())
    }
    [void] previousRotation_0() {
        $this.sprite.prevFrame_0()
        $this.angleInfo.adjustAngle_1($this.sprite.getFrame_0())
    }
    [void] setFrameByDirection_1($direction) {
        $angle = $this.directionUtil.getFrameAngle_1($direction)
        $this.adjustFrameToAngle_1($angle)
    }
    [void] setFrameToAngle_1($angle) {
        $this.adjustFrameToAngle_1($angle)
    }
    [void] setFrame_1($index) {
        $this.sprite.setFrame_1($index)
        $this.angleInfo.adjustAngle_1($this.getFrame_0())
    }
    [void] adjustFrameToAngle_1($angle) {
        $this.adjustFrame_1($angle.getValue_0())
    }
    [void] adjustFrame_1($angle) {
        $this.setFrame_1($this.frameUtil.getFrameForAngle_2($angle, $this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))
    }
}


