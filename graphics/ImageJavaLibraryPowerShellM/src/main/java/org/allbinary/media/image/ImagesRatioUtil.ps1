# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImagesRatioUtil : JObject {
    [object] $logUtil = $null
    [object] $imageUtil = $null
    static [object] $instance = $null

    static ImagesRatioUtil() {
        [ImagesRatioUtil]::instance = [ImagesRatioUtil]::new().jinit_ImagesRatioUtil_0()
    }

    [void] initFields_ImagesRatioUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.imageUtil = [ImageUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ImagesRatioUtil]::instance
        return $null
    }
    [object] jinit_ImagesRatioUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImagesRatioUtil()
        return $this
    }
    [object] isEqual_2($bufferedImageArray, $totalImages) {
        $end = $totalImages
        if (($bufferedImageArray.Length -lt $totalImages)) {
            $end = $bufferedImageArray.Length
        }
        $ratio = (([double]($bufferedImageArray[0].getWidth_0()) / [double]($bufferedImageArray[0].getHeight_0())))
        $index = 1
        for (; ($index -lt $end); $index++) {
            if (($ratio -ne (([double]($bufferedImageArray[$index].getWidth_0()) / [double]($bufferedImageArray[$index].getHeight_0()))))) {
                return $false
            }
        }
        return $true
        return $null
    }
    [object] getAverage_2($bufferedImageArray, $totalImages) {
        $ratio = 0.0
        $end = $totalImages
        if (($bufferedImageArray.Length -lt $totalImages)) {
            $end = $bufferedImageArray.Length
        }
        $index = 0
        for (; ($index -lt $end); $index++) {
            $ratio = ($ratio + (([double]($bufferedImageArray[$index].getWidth_0()) / [double]($bufferedImageArray[$index].getHeight_0()))))
        }
        return (($ratio / [double]($end)))
        return $null
    }
    [object] fudge_2($bufferedImage, $ratio) {
        $imageRatio = (([double]($bufferedImage.getWidth_0()) / [double]($bufferedImage.getHeight_0())))
        $point = [Point]::new().jinit_Point_0()
        $newHeight = $bufferedImage.getHeight_0()
        $newWidth = $bufferedImage.getWidth_0()
        if (($ratio -gt $imageRatio)) {
            $newWidth = [JR]::d2i((([double]($bufferedImage.getHeight_0()) * $ratio)))
            $point.x = [JR]::idiv(([JR]::i32($newWidth - $bufferedImage.getWidth_0())), 2)
        } else {
            $newHeight = [JR]::d2i((([double]($bufferedImage.getWidth_0()) / $ratio)))
            $point.y = [JR]::idiv(([JR]::i32($newHeight - $bufferedImage.getHeight_0())), 2)
        }
        $commonLabels = [CommonLabels]::getInstance_0()
        $this.logUtil.putF_3(((((((((($commonLabels.WIDTH_LABEL + [JR]::str($bufferedImage.getWidth_0())) + ' newWidth: ') + [JR]::str($newWidth)) + $commonLabels.HEIGHT_LABEL) + [JR]::str($bufferedImage.getHeight_0())) + ' newHeight: ') + [JR]::str($newHeight)) + ' needed ratio: ') + [JR]::str((([double]($newWidth) / [double]($newHeight))))), $this, 'fudge')
        $newBufferedImage = $this.imageUtil.create_2($newWidth, $newHeight)
        $g = $newBufferedImage.createGraphics_0()
        if (($point.x -gt 0)) {
            $firstColumnBufferedImage = $bufferedImage.getSubimage_4(0, 0, 1, $bufferedImage.getHeight_0())
            $lastColumnBufferedImage = $bufferedImage.getSubimage_4([JR]::i32($bufferedImage.getWidth_0() - 1), 0, 1, $bufferedImage.getHeight_0())
            $this.logUtil.putF_3('Draw some columns to fill in gap', $this, 'fudge')
            $index = 0
            for (; ($index -lt $point.x); $index++) {
                $g.drawImage_4($firstColumnBufferedImage, $index, 0, $null)
                $g.drawImage_4($lastColumnBufferedImage, [JR]::i32($newWidth - $index), 0, $null)
            }
        }
        if (($point.y -gt 0)) {
            $firstRowBufferedImage = $bufferedImage.getSubimage_4(0, 0, $bufferedImage.getWidth_0(), 1)
            $lastRowBufferedImage = $bufferedImage.getSubimage_4(0, [JR]::i32($bufferedImage.getHeight_0() - 1), $bufferedImage.getWidth_0(), 1)
            $this.logUtil.putF_3('Draw some rows to fill in gap', $this, 'fudge')
            $index = 0
            for (; ($index -lt $point.y); $index++) {
                $g.drawImage_4($firstRowBufferedImage, 0, $index, $null)
                $g.drawImage_4($lastRowBufferedImage, 0, [JR]::i32($newHeight - $index), $null)
            }
        }
        $g.drawImage_6($bufferedImage, $point.x, $point.y, $bufferedImage.getWidth_0(), $bufferedImage.getHeight_0(), $null)
        return $newBufferedImage
        return $null
    }
    [object] fudge_3($bufferedImageArray, $totalImages, $ratio) {
        $end = $totalImages
        if (($bufferedImageArray.Length -lt $totalImages)) {
            $end = $bufferedImageArray.Length
        }
        $fudgedBufferedImageArray = [object[]]::new($end)
        $index = 0
        for (; ($index -lt $end); $index++) {
            $fudgedBufferedImageArray[$index] = $this.fudge_2($bufferedImageArray[$index], $ratio)
        }
        return $fudgedBufferedImageArray
        return $null
    }
}


