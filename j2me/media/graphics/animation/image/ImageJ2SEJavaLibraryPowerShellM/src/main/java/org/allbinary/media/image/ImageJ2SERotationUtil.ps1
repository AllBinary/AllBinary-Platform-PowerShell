# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageJ2SERotationUtil : JObject {
    [object] $imageUtil = $null
    [object] $imageJ2SEUtil = $null
    [object] $TWO_PIE = 0.0
    static [object] $instance = $null

    static ImageJ2SERotationUtil() {
        [ImageJ2SERotationUtil]::instance = [ImageJ2SERotationUtil]::new().jinit_ImageJ2SERotationUtil_0()
    }

    [void] initFields_ImageJ2SERotationUtil() {
        $this.imageUtil = [ImageUtil]::getInstance_0()
        $this.imageJ2SEUtil = [ImageJ2SEUtil]::getInstance_0()
        $this.TWO_PIE = (2.0 * [JMath]::PI)
    }
    static [object] getInstance_0() {
        return [ImageJ2SERotationUtil]::instance
        return $null
    }
    [object] jinit_ImageJ2SERotationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageJ2SERotationUtil()
        return $this
    }
    [object] getRotatedImage_2($bufferedImage, $totalAngle) {
        return $this.getRotatedImageRadians_2($bufferedImage, (($this.TWO_PIE * [double]($totalAngle)) / 360.0))
        return $null
    }
    [object] getRotatedImageRadians_2($bufferedImage, $radians) {
        $newBufferedImage = $this.imageUtil.create_2($bufferedImage.getWidth_1($null), $bufferedImage.getHeight_1($null))
        return $this.drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $newBufferedImage.createGraphics_0(), $radians)
        return $null
    }
    [object] drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $g, $radians) {
        $g.rotate_3($radians, [JR]::div($newBufferedImage.getWidth_1($null), 2), [JR]::div($newBufferedImage.getHeight_1($null), 2))
        $g.drawImage_6($bufferedImage, 0, 0, $bufferedImage.getWidth_1($null), $bufferedImage.getHeight_1($null), $null)
        $g.dispose_0()
        return $newBufferedImage
        return $null
    }
    [object] rotateImage_3($bufferedImage, $newBufferedImage, $totalAngle) {
        $g = $newBufferedImage.createGraphics_0()
        $g.setBackground_1($this.imageJ2SEUtil.TRANSPARENT_COLOR)
        $g.clearRect_4(0, 0, $newBufferedImage.getWidth_0(), $newBufferedImage.getHeight_0())
        return $this.drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $g, (($this.TWO_PIE * [double]($totalAngle)) / 360.0))
        return $null
    }
    [object] createRotatedImage_3($bufferedImage, $newBufferedImage, $totalAngle) {
        $g = $newBufferedImage.createGraphics_0()
        return $this.drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $g, (($this.TWO_PIE * [double]($totalAngle)) / 360.0))
        return $null
    }
    [object] getRotatedImages_3($bufferedImage, $numberOfFrames, $totalAngle) {
        $bufferedImageArray = [object[]]::new($numberOfFrames)
        $arc = ((($this.TWO_PIE) * [double]($totalAngle)) / 360.0)
        $size = $bufferedImageArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $radians = ((($arc / [double]($size))) * [double]($index))
            $bufferedImageArray[$index] = $this.getRotatedImageRadians_2($bufferedImage, $radians)
        }
        return $bufferedImageArray
        return $null
    }
    [object] createSpriteImage_1($bufferedImageArray) {
        $columns = 9
        $rows = 0
        $size = $bufferedImageArray.Length
        if (($size -lt $columns)) {
            $columns = $size
        }
        $rows = ([JR]::idiv($size, $columns))
        if ((($size % $columns) -ne 0)) {
            $rows++
        }
        $firstBufferedImage = $bufferedImageArray[0]
        $bufferedImage = $this.imageUtil.create_2(($firstBufferedImage.getWidth_1($null) * $columns), ($firstBufferedImage.getHeight_1($null) * $rows))
        $g = $bufferedImage.createGraphics_0()
        $columnIndex = 0
        $rowIndex = 0
        $nextBufferedImage = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            if ((([JR]::idiv($index, 9) -ne 0) -and (($index % 9) -eq 0))) {
                $rowIndex++
                $columnIndex = 0
            }
            $nextBufferedImage = $bufferedImageArray[$index]
            $g.drawImage_6($nextBufferedImage, ($nextBufferedImage.getWidth_1($null) * $columnIndex), ($nextBufferedImage.getHeight_1($null) * $rowIndex), $nextBufferedImage.getWidth_1($null), $nextBufferedImage.getHeight_1($null), $null)
            $columnIndex++
        }
        $g.dispose_0()
        return $bufferedImage
        return $null
    }
}


