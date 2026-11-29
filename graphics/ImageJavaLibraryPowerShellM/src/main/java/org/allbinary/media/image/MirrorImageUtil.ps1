# Generated Code Do Not Modify
# package org.allbinary.media.image

class MirrorImageUtil : JObject {
    [object] $logUtil = $null
    [object] $imageUtil = $null
    static [object] $instance = $null

    static MirrorImageUtil() {
        [MirrorImageUtil]::instance = [MirrorImageUtil]::new().jinit_MirrorImageUtil_0()
    }

    [void] initFields_MirrorImageUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.imageUtil = [ImageUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [MirrorImageUtil]::instance
        return $null
    }
    [object] jinit_MirrorImageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MirrorImageUtil()
        return $this
    }
    [object] getImage_3($bufferedImage, $verticle, $horizontal) {
        $this.logUtil.putF_3('Starting', $this, 'getImage')
        $newBufferedImage = $this.imageUtil.create_2($bufferedImage.getWidth_1($null), $bufferedImage.getHeight_1($null))
        $g = $newBufferedImage.createGraphics_0()
        if ($verticle) {
            $tx = [AffineTransform]::getScaleInstance_2(1, [JR]::i32(-1))
            $tx.translate_2(0, (-$bufferedImage.getHeight_1($null)))
            $op = [AffineTransformOp]::new().jinit_AffineTransformOp_2($tx, [AffineTransformOp]::TYPE_NEAREST_NEIGHBOR)
            $bufferedImage = $op.filter_2($bufferedImage, $null)
        }
        if ($horizontal) {
            $tx = [AffineTransform]::getScaleInstance_2([JR]::i32(-1), 1)
            $tx.translate_2((-$bufferedImage.getWidth_1($null)), 0)
            $op = [AffineTransformOp]::new().jinit_AffineTransformOp_2($tx, [AffineTransformOp]::TYPE_NEAREST_NEIGHBOR)
            $bufferedImage = $op.filter_2($bufferedImage, $null)
        }
        $g.drawImage_6($bufferedImage, 0, 0, $bufferedImage.getWidth_1($null), $bufferedImage.getHeight_1($null), $null)
        $g.dispose_0()
        return $newBufferedImage
        return $null
    }
    [object] getImages_3($bufferedImage, $verticle, $horizontal) {
        $width = $bufferedImage.getWidth_0()
        $height = $bufferedImage.getHeight_0()
        $cellHeight = $height
        $cellWidth = $height
        $numberOfFramesPerOrientation = [JR]::idiv($width, $cellWidth)
        $numberOfFrames = $numberOfFramesPerOrientation
        if ($verticle) {
            $numberOfFrames = [JR]::imul($numberOfFrames, 2)
        }
        if ($horizontal) {
            $numberOfFrames = [JR]::imul($numberOfFrames, 2)
        }
        $this.logUtil.putF_3(((('numberOfFramesPerOrientation: ' + [JR]::str($numberOfFramesPerOrientation)) + ' numberOfFrames: ') + [JR]::str($numberOfFrames)), $this, 'getImages')
        $bufferedImageArray = [object[]]::new($numberOfFrames)
        $y = 0
        $index = 0
        for (; ($index -lt $numberOfFramesPerOrientation); $index++) {
            $x = [JR]::imul($index, $cellWidth)
            $bufferedImageArray[$index] = $bufferedImage.getSubimage_4($x, $y, $cellWidth, $cellHeight)
        }
        $index = 0
        for (; ($index -lt $numberOfFramesPerOrientation); $index++) {
            $bufferedImageArray[[JR]::i32($index + $numberOfFramesPerOrientation)] = $this.getImage_3($bufferedImageArray[$index], $verticle, $horizontal)
        }
        return $bufferedImageArray
        return $null
    }
}


