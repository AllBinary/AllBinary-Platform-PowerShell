# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageArrayAnimation : IndexedAnimation {
    [object] $imageArray = $null
    [object] $totalFrames = 0
    [object] $circularIndexUtil = $null
    [object] $anchor = 0

    [void] initFields_ImageArrayAnimation() {
        $this.imageArray = [NullImage]::NULL_IMAGE_ARRAY
        $this.circularIndexUtil = [CircularIndexUtil]::NULL_CIRCULAR_INDEX_UTIL
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_ImageArrayAnimation_2($imageArray_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_ImageArrayAnimation()
        $this.setImageArray_1($imageArray_l)
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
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
        return $this.totalFrames
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [object] getImage_1($index) {
        return $this.imageArray[$index]
        return $null
    }
    [object] getImageArray_0() {
        return $this.imageArray
        return $null
    }
    [void] setImageArray_1($imageArray_l) {
        $this.imageArray = $imageArray_l
        $this.totalFrames = $imageArray_l.Length
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.totalFrames)
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawImage_4($this.imageArray[$this.circularIndexUtil.getIndex_0()], $x, $y, $this.anchor)
    }
}


