# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageSegmentAnimation : ImageAnimation {
    [object] $startX = 0
    [object] $startY = 0
    [object] $drawWidth = 0
    [object] $drawHeight = 0
    [object] $circularIndexUtil = $null
    [object] $sequenceArray = $null

    [void] initFields_ImageSegmentAnimation() {
    }
    [object] jinit_ImageSegmentAnimation_3($image_l, $sequenceArray_l, $animationBehavior) {
        $this.jinit_ImageAnimation_2($image_l, $animationBehavior)
        $this.initFields_ImageSegmentAnimation()
        $this.startX = 0
        $this.startY = 0
        $this.drawWidth = $this.getImage_0().getWidth_0()
        $this.drawHeight = $this.getImage_0().getHeight_0()
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.drawHeight)
        $this.sequenceArray = $sequenceArray_l
        return $this
    }
    [void] nextFrame_0() {
        $this.circularIndexUtil.next_0()
    }
    [void] previousFrame_0() {
        $this.circularIndexUtil.previous_0()
    }
    [void] setFrame_1($index) {
        $this.circularIndexUtil.setIndex_1($index)
    }
    [object] getFrame_0() {
        return $this.circularIndexUtil.getIndex_0()
        return $null
    }
    [object] getSize_0() {
        return $this.circularIndexUtil.getSize_0()
        return $null
    }
    [void] setSequence_1($sequenceArray_l) {
        $this.sequenceArray = $sequenceArray_l
    }
    [object] getSequence_0() {
        return $this.sequenceArray
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
    }
    [object] getStartX_0() {
        return $this.startX
        return $null
    }
    [void] setStartX_1($startX_l) {
        $this.startX = $startX_l
    }
    [object] getStartY_0() {
        return $this.startY
        return $null
    }
    [void] setStartY_1($startY_l) {
        $this.startY = $startY_l
    }
    [object] getDrawWidth_0() {
        return $this.drawWidth
        return $null
    }
    [void] setDrawWidth_1($drawWidth_l) {
        $this.drawWidth = $drawWidth_l
    }
    [object] getDrawHeight_0() {
        return $this.drawHeight
        return $null
    }
    [void] setDrawHeight_1($drawHeight_l) {
        $this.drawHeight = $drawHeight_l
    }
}


